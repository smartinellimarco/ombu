#include "tree_sitter/parser.h"

#include <string.h>
#include <wctype.h>

// The text between tags, the bodies that aren't Liquid, and the ends of the lines of {% liquid %}.

enum TokenType {
    FRONT_MATTER,
    TEXT,
    TAG_START,
    CLAUSE_START,
    LINE_END,
    RAW_TEXT,
    VERBATIM_TEXT,
    COMMENT_TEXT,
    COMMENT_LINES,
    TAG_COMMENT,
    LINE_COMMENT,
    DOC_TEXT,
    ERROR_SENTINEL,
};

#define MAX_WORD 16

static void advance(TSLexer *lexer) { lexer->advance(lexer, false); }

static bool is_line_break(int32_t c) { return c == '\n' || c == '\r'; }

static bool found(TSLexer *lexer, enum TokenType token) {
    lexer->result_symbol = token;
    return true;
}

// The word at the cursor, cut when it is longer than any that matters.
static void read_word(TSLexer *lexer, char *word) {
    size_t length = 0;

    while (iswalnum(lexer->lookahead) || lexer->lookahead == '_') {
        if (length < MAX_WORD - 1) word[length++] = (char)lexer->lookahead;
        advance(lexer);
    }

    word[length] = 0;
}

static bool is_one_of(const char *word, const char *const *names) {
    for (; *names; names++) {
        if (strcmp(word, *names) == 0) return true;
    }

    return false;
}

// After a `{%` or a `{%-`.
static void read_tag_name(TSLexer *lexer, char *word) {
    while (iswspace(lexer->lookahead)) advance(lexer);
    read_word(lexer, word);
}

static bool scan_front_matter(TSLexer *lexer) {
    for (int i = 0; i < 3; i++) {
        if (lexer->lookahead != '-') return false;
        advance(lexer);
    }

    while (!lexer->eof(lexer)) {
        while (!lexer->eof(lexer) && lexer->lookahead != '\n') advance(lexer);
        advance(lexer);

        int dashes = 0;
        while (lexer->lookahead == '-') {
            dashes++;
            advance(lexer);
        }

        while (lexer->lookahead == ' ') advance(lexer);

        if (dashes == 3 && (lexer->eof(lexer) || is_line_break(lexer->lookahead))) {
            lexer->mark_end(lexer);
            return found(lexer, FRONT_MATTER);
        }
    }

    return false;
}

// Up to a `{{` or a `{%`.
static bool scan_text(TSLexer *lexer) {
    bool has_text = false;

    while (!lexer->eof(lexer)) {
        lexer->mark_end(lexer);

        if (lexer->lookahead == '{') {
            advance(lexer);
            if (lexer->lookahead == '{' || lexer->lookahead == '%') break;
        } else {
            advance(lexer);
        }

        has_text = true;
        lexer->mark_end(lexer);
    }

    return has_text && found(lexer, TEXT);
}

// `{%`, that starts a tag, or what ends the body before it.
static bool scan_tag_start(TSLexer *lexer) {
    static const char *const CLAUSES[] = {
        "else", "elsif", "endcapture", "endcase", "endfor", "endform", "endhighlight", "endif", "endifchanged",
        "endpaginate", "endstyle", "endtablerow", "endunless", "when", NULL};
    char word[MAX_WORD];

    if (lexer->lookahead != '%') return false;
    advance(lexer);
    if (lexer->lookahead == '-') advance(lexer);
    lexer->mark_end(lexer);

    read_tag_name(lexer, word);

    return found(lexer, is_one_of(word, CLAUSES) ? CLAUSE_START : TAG_START);
}

// Up to the tag that ends it, or the `{%` of that tag when there is nothing. With no tag yet, it is all the text left. A
// comment has others inside.
static bool scan_body(TSLexer *lexer, enum TokenType token) {
    static const char *const RAW[] = {"endraw", NULL};
    static const char *const COMMENT[] = {"endcomment", NULL};
    static const char *const VERBATIM[] = {"endjavascript", "endschema", "endstylesheet", NULL};
    const char *const *ends = token == RAW_TEXT ? RAW : token == COMMENT_TEXT ? COMMENT : VERBATIM;
    char word[MAX_WORD];
    bool has_text = false;
    int depth = 0;

    while (!lexer->eof(lexer)) {
        lexer->mark_end(lexer);

        if (lexer->lookahead != '{') {
            advance(lexer);
            has_text = true;
            continue;
        }

        advance(lexer);
        if (lexer->lookahead == '%') {
            advance(lexer);
            if (lexer->lookahead == '-') advance(lexer);
            if (!has_text) lexer->mark_end(lexer);
            read_tag_name(lexer, word);

            if (token == COMMENT_TEXT && strcmp(word, "comment") == 0) depth++;
            if (is_one_of(word, ends) && depth-- == 0) return found(lexer, has_text ? token : TAG_START);
        }

        has_text = true;
    }

    lexer->mark_end(lexer);

    return has_text && found(lexer, token);
}

// In {% liquid %}, up to the line of `endcomment`.
static bool scan_comment_lines(TSLexer *lexer) {
    char word[MAX_WORD];
    bool has_text = false;
    int depth = 0;

    while (!lexer->eof(lexer)) {
        while (iswspace(lexer->lookahead)) lexer->advance(lexer, !has_text);

        read_word(lexer, word);

        if (strcmp(word, "comment") == 0) depth++;
        if (strcmp(word, "endcomment") == 0 && depth-- == 0) return has_text && found(lexer, COMMENT_LINES);

        while (!lexer->eof(lexer) && !is_line_break(lexer->lookahead)) advance(lexer);

        has_text = true;
        lexer->mark_end(lexer);
    }

    return false;
}

// `# ...`, to the end of its line in {% liquid %}, and to the one of its tag in another.
static bool scan_hash_comment(TSLexer *lexer, enum TokenType token) {
    while (!lexer->eof(lexer) && !(token == LINE_COMMENT && is_line_break(lexer->lookahead))) {
        if (iswspace(lexer->lookahead)) {
            advance(lexer);
            continue;
        }

        lexer->mark_end(lexer);

        if (lexer->lookahead == '-') advance(lexer);
        if (lexer->lookahead == '%') {
            advance(lexer);
            if (lexer->lookahead == '}') break;
        } else {
            advance(lexer);
        }

        lexer->mark_end(lexer);
    }

    return found(lexer, token);
}

// Up to the next `@param`, or to {% enddoc %}, whose `{%` it is when there is nothing.
static bool scan_doc_text(TSLexer *lexer) {
    char word[MAX_WORD];
    bool has_text = false;

    while (!lexer->eof(lexer)) {
        if (iswspace(lexer->lookahead)) {
            lexer->advance(lexer, !has_text);
            continue;
        }

        if (lexer->lookahead == '@') {
            advance(lexer);
            read_word(lexer, word);
            if (strcmp(word, "param") == 0 || strcmp(word, "example") == 0 || strcmp(word, "description") == 0 ||
                strcmp(word, "prompt") == 0) {
                break;
            }
        } else if (lexer->lookahead == '{') {
            advance(lexer);
            if (lexer->lookahead == '%') {
                advance(lexer);
                if (lexer->lookahead == '-') advance(lexer);
                if (!has_text) lexer->mark_end(lexer);
                read_tag_name(lexer, word);
                if (strcmp(word, "enddoc") == 0) return found(lexer, has_text ? DOC_TEXT : TAG_START);
            }
        } else {
            advance(lexer);
        }

        has_text = true;
        lexer->mark_end(lexer);
    }

    return has_text && found(lexer, DOC_TEXT);
}

static bool scan_line_end(TSLexer *lexer) {
    if (is_line_break(lexer->lookahead)) {
        advance(lexer);
        lexer->mark_end(lexer);
        return found(lexer, LINE_END);
    }

    lexer->mark_end(lexer);
    if (lexer->lookahead == '-') advance(lexer);

    return lexer->lookahead == '%' && found(lexer, LINE_END);
}

bool tree_sitter_liquid_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid_symbols) {
    if (valid_symbols[ERROR_SENTINEL]) {
        while (iswspace(lexer->lookahead)) lexer->advance(lexer, true);
        if (lexer->lookahead != '{') return false;
        advance(lexer);
        return scan_tag_start(lexer);
    }

    if (valid_symbols[FRONT_MATTER] && lexer->lookahead == '-') {
        if (scan_front_matter(lexer)) return true;
        return scan_text(lexer);
    }

    if (valid_symbols[TEXT] && lexer->lookahead != '{') return scan_text(lexer);
    if (valid_symbols[RAW_TEXT]) return scan_body(lexer, RAW_TEXT);
    if (valid_symbols[VERBATIM_TEXT]) return scan_body(lexer, VERBATIM_TEXT);
    if (valid_symbols[COMMENT_TEXT]) return scan_body(lexer, COMMENT_TEXT);
    if (valid_symbols[COMMENT_LINES]) return scan_comment_lines(lexer);
    if (valid_symbols[DOC_TEXT]) return scan_doc_text(lexer);

    while (iswspace(lexer->lookahead) && !(valid_symbols[LINE_END] && is_line_break(lexer->lookahead))) {
        lexer->advance(lexer, true);
    }

    if (valid_symbols[LINE_END] && scan_line_end(lexer)) return true;

    if (lexer->lookahead == '#' && valid_symbols[TAG_COMMENT]) return scan_hash_comment(lexer, TAG_COMMENT);
    if (lexer->lookahead == '#' && valid_symbols[LINE_COMMENT]) return scan_hash_comment(lexer, LINE_COMMENT);

    if (lexer->lookahead == '{' && (valid_symbols[TAG_START] || valid_symbols[CLAUSE_START])) {
        advance(lexer);
        if (scan_tag_start(lexer)) return true;
        if (lexer->lookahead == '{' || !valid_symbols[TEXT]) return false;
        return scan_text(lexer) || found(lexer, TEXT);
    }

    return false;
}

void *tree_sitter_liquid_external_scanner_create(void) { return NULL; }

void tree_sitter_liquid_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_liquid_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_liquid_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}
