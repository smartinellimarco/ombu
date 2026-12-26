#include "tree_sitter/alloc.h"
#include "tree_sitter/parser.h"

#include <string.h>
#include <wctype.h>

// The text of a template goes up to a `$` or a `#` that starts something

enum { TEXT, ESCAPE, RAW_TEXT, STRING_START, STRING_TEXT, STRING_END, DOT, CALL_START, INDEX_START };

enum { MAX_DEPTH = 16 };

// How many strings with references are open, one in another
typedef struct {
    uint8_t depth;
} Scanner;

static void advance(TSLexer *lexer) { lexer->advance(lexer, false); }

static bool is_letter(int32_t c) { return (c < 128 && iswalpha(c)) || c == '_'; }

static bool is_of_name(int32_t c) { return is_letter(c) || (c < 128 && iswdigit(c)); }

// `$a`, `$!a`, `${a}` and `$!{a}`, after their `$`
static bool is_reference(TSLexer *lexer) {
    if (lexer->lookahead == '!') advance(lexer);
    if (lexer->lookahead == '{') advance(lexer);

    return is_letter(lexer->lookahead);
}

// `##`, `#*`, `#[[`, `#end`, `#{else}` and anything with arguments, after its `#`. `#fff` is text.
static bool is_directive(TSLexer *lexer) {
    static const char *const alone[] = {"break", "else", "end", "stop"};
    char name[8];
    unsigned length = 0;

    if (lexer->lookahead == '#' || lexer->lookahead == '*') return true;

    if (lexer->lookahead == '[') {
        advance(lexer);
        return lexer->lookahead == '[';
    }

    bool has_braces = lexer->lookahead == '{';
    if (has_braces) advance(lexer);
    if (lexer->lookahead == '@') advance(lexer);
    if (!is_letter(lexer->lookahead)) return false;

    for (; is_of_name(lexer->lookahead); advance(lexer)) {
        if (length < sizeof(name) - 1) name[length++] = (char)lexer->lookahead;
    }

    name[length] = 0;

    if (has_braces) {
        if (lexer->lookahead != '}') return false;
        advance(lexer);
    }

    for (unsigned i = 0; i < 4; i++) {
        if (strcmp(name, alone[i]) == 0) return true;
    }

    while (iswspace(lexer->lookahead)) advance(lexer);

    return lexer->lookahead == '(';
}

static bool starts(TSLexer *lexer) {
    int32_t c = lexer->lookahead;
    if (c != '$' && c != '#') return false;
    advance(lexer);

    return c == '$' ? is_reference(lexer) : is_directive(lexer);
}

// The `id` of `$refs.a.init(id)` can't be one, so what is after the `$refs.a.init` is text
static bool starts_an_argument(TSLexer *lexer) {
    static const char *const words[] = {"false", "not", "null", "true"};
    char word[8];
    unsigned length = 0;

    while (iswspace(lexer->lookahead)) advance(lexer);

    if (!is_letter(lexer->lookahead)) {
        return lexer->eof(lexer) || (lexer->lookahead < 128 && strchr(")$\"'-0123456789[{(!", lexer->lookahead));
    }

    for (; is_of_name(lexer->lookahead); advance(lexer)) {
        if (length < sizeof(word) - 1) word[length++] = (char)lexer->lookahead;
    }

    word[length] = 0;

    for (unsigned i = 0; i < 4; i++) {
        if (strcmp(word, words[i]) == 0) return true;
    }

    return false;
}

static bool scan_text(TSLexer *lexer, bool has_text) {
    lexer->result_symbol = TEXT;

    while (!lexer->eof(lexer)) {
        lexer->mark_end(lexer);
        unsigned slashes = 0;

        for (; lexer->lookahead == '\\'; slashes++) advance(lexer);

        if (slashes > 0 && (lexer->lookahead == '$' || lexer->lookahead == '#')) {
            if (has_text) return true;

            // `\$a` writes `$a`, and `\\$a` a `\` and what `$a` is
            if (slashes % 2 == 1) advance(lexer);
            lexer->mark_end(lexer);
            lexer->result_symbol = ESCAPE;
            return true;
        }

        if (slashes > 0) {
            has_text = true;
            continue;
        }

        if (lexer->lookahead == '$' || lexer->lookahead == '#') {
            if (starts(lexer)) return has_text;
            has_text = true;
            continue;
        }

        advance(lexer);
        has_text = true;
    }

    lexer->mark_end(lexer);

    return has_text;
}

static bool scan_raw(TSLexer *lexer) {
    bool has_text = false;
    lexer->result_symbol = RAW_TEXT;

    while (!lexer->eof(lexer)) {
        lexer->mark_end(lexer);

        if (lexer->lookahead == ']') {
            advance(lexer);

            if (lexer->lookahead == ']') {
                advance(lexer);
                if (lexer->lookahead == '#') return has_text;
            }
        } else {
            advance(lexer);
        }

        has_text = true;
    }

    return false;
}

// The quotes that a string is written with: `"`, inside of one `""`, and inside of that `""""`
static unsigned quotes_at(unsigned depth) { return 1U << depth; }

static unsigned skip_quotes(TSLexer *lexer, unsigned most) {
    unsigned count = 0;
    for (; count < most && lexer->lookahead == '"'; count++) advance(lexer);

    return count;
}

static bool scan_string_start(Scanner *scanner, TSLexer *lexer) {
    unsigned quotes = quotes_at(scanner->depth);

    while (iswspace(lexer->lookahead)) lexer->advance(lexer, true);

    if (scanner->depth == MAX_DEPTH || skip_quotes(lexer, quotes) < quotes) return false;
    lexer->mark_end(lexer);
    lexer->result_symbol = STRING_START;
    scanner->depth++;

    return true;
}

static bool scan_string(Scanner *scanner, TSLexer *lexer, bool has_text) {
    unsigned quotes = quotes_at(scanner->depth - 1);
    lexer->result_symbol = STRING_TEXT;

    for (; !lexer->eof(lexer); has_text = true) {
        lexer->mark_end(lexer);

        if (lexer->lookahead == '"') {
            if (skip_quotes(lexer, quotes) < quotes) continue;
            if (!has_text) lexer->mark_end(lexer);
            if (skip_quotes(lexer, quotes) == quotes) continue;
            if (has_text) return true;

            lexer->result_symbol = STRING_END;
            scanner->depth--;
            return true;
        }

        int32_t c = lexer->lookahead;
        advance(lexer);
        if (c == '$' && is_reference(lexer)) return has_text;
    }

    return false;
}

void *tree_sitter_velocity_external_scanner_create(void) { return ts_calloc(1, sizeof(Scanner)); }

void tree_sitter_velocity_external_scanner_destroy(void *payload) { ts_free(payload); }

unsigned tree_sitter_velocity_external_scanner_serialize(void *payload, char *buffer) {
    buffer[0] = (char)((Scanner *)payload)->depth;

    return 1;
}

void tree_sitter_velocity_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
    ((Scanner *)payload)->depth = length > 0 ? (uint8_t)buffer[0] : 0;
}

bool tree_sitter_velocity_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid_symbols) {
    Scanner *scanner = payload;
    int32_t c = lexer->lookahead;

    if (c == '[' && valid_symbols[INDEX_START]) {
        advance(lexer);
        lexer->result_symbol = INDEX_START;
        return true;
    }

    bool has_paren = valid_symbols[CALL_START] && c == '(';

    if (has_paren) {
        advance(lexer);
        lexer->mark_end(lexer);
        lexer->result_symbol = CALL_START;
        if (starts_an_argument(lexer)) return true;
    }

    bool has_dot = valid_symbols[DOT] && c == '.';

    if (has_dot) {
        advance(lexer);
        lexer->mark_end(lexer);
        lexer->result_symbol = DOT;
        if (is_letter(lexer->lookahead)) return true;
    }

    if (valid_symbols[RAW_TEXT]) return scan_raw(lexer);
    if (valid_symbols[STRING_TEXT] && scanner->depth > 0) return scan_string(scanner, lexer, has_dot || has_paren);
    if (valid_symbols[TEXT]) return scan_text(lexer, has_dot || has_paren);

    return valid_symbols[STRING_START] && !has_dot && !has_paren && scan_string_start(scanner, lexer);
}
