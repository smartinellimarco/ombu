#include "tree_sitter/parser.h"

#include <string.h>
#include <wctype.h>

// The text between the tags, what isn't read, and which tags end the body they are in.

enum { TEXT, TAG_START, CLAUSE_START, RAW_TEXT, FRONT_MATTER, RECOVERY };

#define MAX_WORD 20

static void advance(TSLexer *lexer) { lexer->advance(lexer, false); }

static bool found(TSLexer *lexer, int symbol) {
    lexer->result_symbol = symbol;
    return true;
}

static bool is_one_of(const char *word, const char *const *words) {
    for (; *words; words++) {
        if (strcmp(word, *words) == 0) return true;
    }

    return false;
}

static bool is_clause(const char *word) {
    static const char *const CLAUSES[] = {"case", "default", "elif", "else", "elseif", "elsif", "empty", "plural", "pluralize", NULL};
    static const char *const BODIES[] = {
        "apply", "asyncAll", "asyncEach", "autoescape", "block", "blocktrans", "blocktranslate", "cache", "call", "comment",
        "component", "embed", "filter", "for", "guard", "if", "ifAsync", "ifchanged", "language", "localize", "localtime", "macro", "raw",
        "sandbox", "set", "spaceless", "stopwatch", "switch", "timezone", "trans", "verbatim", "with", NULL};

    return word[0] == '/' || is_one_of(word, CLAUSES) || (strncmp(word, "end", 3) == 0 && is_one_of(word + 3, BODIES));
}

// After the `{` of a `{%`: its sign, which is where a token ends, and the name of the tag.
static bool read_tag(TSLexer *lexer, char *word, bool marks) {
    size_t length = 0;

    if (lexer->lookahead != '%') return false;
    advance(lexer);

    if (lexer->lookahead == '-' || lexer->lookahead == '+' || lexer->lookahead == '~') advance(lexer);
    if (marks) lexer->mark_end(lexer);

    while (iswspace(lexer->lookahead)) advance(lexer);

    // {% </button> %}, of Tera
    if (lexer->lookahead == '<') {
        advance(lexer);
        if (lexer->lookahead == '/') word[length++] = '/';
    }

    while (iswalnum(lexer->lookahead) || lexer->lookahead == '_') {
        if (length < MAX_WORD - 1) word[length++] = (char)lexer->lookahead;
        advance(lexer);
    }

    word[length] = 0;

    return true;
}

static bool scan_tag_start(TSLexer *lexer) {
    char word[MAX_WORD];

    return read_tag(lexer, word, true) && found(lexer, is_clause(word) ? CLAUSE_START : TAG_START);
}

// Up to a `{{`, a `{%` or a `{#`.
static bool scan_text(TSLexer *lexer, bool has_text) {
    while (!lexer->eof(lexer)) {
        lexer->mark_end(lexer);

        if (lexer->lookahead == '{') {
            advance(lexer);
            if (lexer->lookahead == '{' || lexer->lookahead == '%' || lexer->lookahead == '#') break;
        } else {
            advance(lexer);
        }

        has_text = true;
        lexer->mark_end(lexer);
    }

    return has_text && found(lexer, TEXT);
}

// Up to the tag that ends it, or its `{%` when there is nothing.
static bool scan_raw_text(TSLexer *lexer) {
    static const char *const ENDS[] = {"endcomment", "endraw", "endverbatim", NULL};
    char word[MAX_WORD];
    bool has_text = false;

    while (!lexer->eof(lexer)) {
        lexer->mark_end(lexer);

        if (lexer->lookahead != '{') {
            advance(lexer);
            has_text = true;
            continue;
        }

        advance(lexer);
        if (read_tag(lexer, word, !has_text) && is_one_of(word, ENDS)) {
            return found(lexer, has_text ? RAW_TEXT : CLAUSE_START);
        }

        has_text = true;
    }

    return false;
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

        if (dashes == 3 && (lexer->eof(lexer) || iswspace(lexer->lookahead))) {
            lexer->mark_end(lexer);
            return found(lexer, FRONT_MATTER);
        }
    }

    return false;
}

static bool scan(TSLexer *lexer, const bool *valid) {
    if (valid[RECOVERY]) {
        while (iswspace(lexer->lookahead)) lexer->advance(lexer, true);
        if (lexer->lookahead != '{') return false;
        advance(lexer);
        return scan_tag_start(lexer);
    }

    if (valid[FRONT_MATTER] && lexer->lookahead == '-') return scan_front_matter(lexer) || scan_text(lexer, true);
    if (valid[RAW_TEXT]) return scan_raw_text(lexer);
    if (!valid[TEXT] && !valid[CLAUSE_START]) return false;
    if (lexer->lookahead != '{') return scan_text(lexer, false);

    advance(lexer);
    if (scan_tag_start(lexer)) return true;
    if (lexer->lookahead == '{' || lexer->lookahead == '#') return false;

    return scan_text(lexer, true);
}

#define JINJA_SCANNER(name)                                                                                            \
    void *tree_sitter_##name##_external_scanner_create(void) { return NULL; }                                          \
    void tree_sitter_##name##_external_scanner_destroy(void *payload) {}                                               \
    unsigned tree_sitter_##name##_external_scanner_serialize(void *payload, char *buffer) { return 0; }                \
    void tree_sitter_##name##_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}      \
    bool tree_sitter_##name##_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {                \
        return scan(lexer, valid);                                                                                     \
    }
