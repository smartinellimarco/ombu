#include "tree_sitter/parser.h"

#include <string.h>
#include <wctype.h>

// The text of a page, that goes up to what starts something, and the code, that goes up to what ends it.
//
// Before this: `INTERPOLATIONS`, the characters that start one with a `{`, and `COMMENT_WITH_BRACES`, whether there is
// `%{-- --}%`, and `SERVER_SCRIPTS`, whether a `<script runat="server">` is code.

enum { TEXT, ESCAPE, CODE, EXPRESSION, DOUBLE_TEXT, SINGLE_TEXT, SCRIPT_TEXT };

static void advance(TSLexer *lexer) { lexer->advance(lexer, false); }

static bool is_letter(int32_t c) { return (c < 128 && iswalpha(c)) || c == '_'; }

static bool is_of_name(int32_t c) { return is_letter(c) || (c < 128 && iswdigit(c)) || c == '-' || c == '.'; }

static bool starts_interpolation(int32_t c) { return c > 0 && c < 128 && strchr(INTERPOLATIONS, c) != NULL; }

// Goes over `word`, in any case, and answers whether it was there
static bool skip_word(TSLexer *lexer, const char *word) {
    for (; *word != 0; word++) {
        if (towlower(lexer->lookahead) != *word) return false;
        advance(lexer);
    }

    return true;
}

// `runat="server"`, in what is left of a tag
static bool runs_at_server(TSLexer *lexer) {
    while (!lexer->eof(lexer) && lexer->lookahead != '>') {
        if (!iswspace(lexer->lookahead)) {
            advance(lexer);
            continue;
        }

        while (iswspace(lexer->lookahead)) advance(lexer);
        if (!skip_word(lexer, "runat")) continue;
        while (iswspace(lexer->lookahead) || lexer->lookahead == '=') advance(lexer);
        if (lexer->lookahead == '"' || lexer->lookahead == '\'') advance(lexer);

        return skip_word(lexer, "server");
    }

    return false;
}

// `<%`, `<a:b`, `</a:b` and `<script runat="server"`, after its `<`
static bool starts_tag(TSLexer *lexer) {
    static const char script[] = "script";
    unsigned at = 0;

    if (lexer->lookahead == '%') return true;

    bool is_end = lexer->lookahead == '/';
    if (is_end) advance(lexer);
    if (!is_letter(lexer->lookahead)) return false;

    for (; is_of_name(lexer->lookahead); advance(lexer)) {
        if (at < sizeof(script)) at = towlower(lexer->lookahead) == script[at] ? at + 1 : sizeof(script);
    }

    if (lexer->lookahead == ':') {
        advance(lexer);
        return is_letter(lexer->lookahead);
    }

    return SERVER_SCRIPTS && !is_end && at == sizeof(script) - 1 && runs_at_server(lexer);
}

static bool starts(TSLexer *lexer) {
    int32_t c = lexer->lookahead;
    advance(lexer);

    if (c == '<') return starts_tag(lexer);
    if (starts_interpolation(c)) return lexer->lookahead == '{';

    return COMMENT_WITH_BRACES && c == '%' && skip_word(lexer, "{--");
}

static bool scan_text(TSLexer *lexer) {
    bool has_text = false;
    lexer->result_symbol = TEXT;

    for (; !lexer->eof(lexer); has_text = true) {
        lexer->mark_end(lexer);
        int32_t c = lexer->lookahead;

        // `\${a}` writes `${a}`
        if (c == '\\') {
            advance(lexer);
            if (!starts_interpolation(lexer->lookahead)) continue;
            if (has_text) return true;

            advance(lexer);
            lexer->mark_end(lexer);
            lexer->result_symbol = ESCAPE;
            return true;
        }

        if (c == '<' || c == '%' || starts_interpolation(c)) {
            if (starts(lexer)) return has_text;
            continue;
        }

        advance(lexer);
    }

    lexer->mark_end(lexer);

    return has_text;
}

// Up to the `%>`, wherever it is. With none yet, it is all the text left
static bool scan_code(TSLexer *lexer) {
    bool has_code = false;

    for (; !lexer->eof(lexer); has_code = true) {
        lexer->mark_end(lexer);
        int32_t c = lexer->lookahead;
        advance(lexer);
        if (c == '%' && lexer->lookahead == '>') return has_code;
    }

    lexer->mark_end(lexer);

    return has_code;
}

// Up to the `}` of the interpolation, over the ones of its code and its strings. In an attribute of JSP a string can be
// `\"a\"`.
static bool scan_expression(TSLexer *lexer) {
    bool has_code = false;
    bool is_escaped = false;
    unsigned depth = 0;
    int32_t quote = 0;

    for (; !lexer->eof(lexer); has_code = true) {
        lexer->mark_end(lexer);
        int32_t c = lexer->lookahead;

        if (c == '}' && depth == 0 && quote == 0) return has_code;
        advance(lexer);

        bool is_escape = c == '\\';
        if (is_escape) c = lexer->lookahead;
        if (is_escape && !lexer->eof(lexer)) advance(lexer);

        if (quote != 0) {
            if (c == quote && is_escape == is_escaped) quote = 0;
        } else {
            if (c == '"' || c == '\'') quote = c;
            is_escaped = is_escape;
            if (c == '{') depth++;
            if (c == '}') depth--;
        }
    }

    return false;
}

static bool scan_value(TSLexer *lexer, int32_t quote) {
    bool has_text = false;

    for (; !lexer->eof(lexer); has_text = true) {
        lexer->mark_end(lexer);
        int32_t c = lexer->lookahead;
        if (c == quote) return has_text;
        advance(lexer);

        if (c == '\\' && !lexer->eof(lexer)) advance(lexer);
        if (c == '<' && lexer->lookahead == '%') return has_text;
        if (starts_interpolation(c) && lexer->lookahead == '{') return has_text;
    }

    return false;
}

static bool scan_script(TSLexer *lexer) {
    bool has_code = false;

    for (; !lexer->eof(lexer); has_code = true) {
        lexer->mark_end(lexer);
        if (lexer->lookahead == '<' && skip_word(lexer, "</script")) return has_code;
        if (lexer->lookahead != '<') advance(lexer);
    }

    lexer->mark_end(lexer);

    return has_code;
}

static bool scan(TSLexer *lexer, const bool *valid_symbols) {
    // In a recovery everything is valid
    if (valid_symbols[TEXT] && valid_symbols[CODE]) return false;

    if (valid_symbols[TEXT]) return scan_text(lexer);

    if (valid_symbols[CODE]) {
        lexer->result_symbol = CODE;
        return scan_code(lexer);
    }

    if (valid_symbols[EXPRESSION]) {
        lexer->result_symbol = EXPRESSION;
        return scan_expression(lexer);
    }

    if (valid_symbols[SCRIPT_TEXT]) {
        lexer->result_symbol = SCRIPT_TEXT;
        return scan_script(lexer);
    }

    if (valid_symbols[DOUBLE_TEXT] || valid_symbols[SINGLE_TEXT]) {
        lexer->result_symbol = valid_symbols[DOUBLE_TEXT] ? DOUBLE_TEXT : SINGLE_TEXT;
        return scan_value(lexer, valid_symbols[DOUBLE_TEXT] ? '"' : '\'');
    }

    return false;
}

#define SCANNER_OF(name)                                                                                               \
    void *tree_sitter_##name##_external_scanner_create(void) { return NULL; }                                          \
    void tree_sitter_##name##_external_scanner_destroy(void *payload) {}                                               \
    unsigned tree_sitter_##name##_external_scanner_serialize(void *payload, char *buffer) { return 0; }                \
    void tree_sitter_##name##_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}      \
    bool tree_sitter_##name##_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid_symbols) {        \
        return scan(lexer, valid_symbols);                                                                             \
    }
