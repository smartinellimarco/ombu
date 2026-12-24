#include "tree_sitter/alloc.h"
#include "tree_sitter/parser.h"

#include <string.h>
#include <wctype.h>

// Where a line ends, what is a label and what is the text of a macro.

enum {
    END_OF_LINE,
    BLANK_LINE,
    COLON,
    LABEL_NAME,
    ACCESS_NAME,
    MACRO_BODY,
    END_OF_DIRECTIVE,
    RECOVERY,
};

#define MAX_WORD 16

typedef struct {
    // `cls: print` after a `:` is no label
    bool after_colon;
} Scanner;

static void skip(TSLexer *lexer) { lexer->advance(lexer, true); }

static void advance(TSLexer *lexer) { lexer->advance(lexer, false); }

static bool found(TSLexer *lexer, int symbol) {
    lexer->result_symbol = symbol;
    return true;
}

static bool is_blank(int32_t c) {
    return c == ' ' || c == '\t' || c == '\r' || c == '\f' || c == 0x1a || c == 0xfeff;
}

static bool is_word(int32_t c) { return iswalnum(c) || c == '_'; }

static bool is_one_of(const char *word, const char *const *words) {
    for (; *words; words++) {
        if (strcmp(word, *words) == 0) return true;
    }

    return false;
}

static void scan_word(TSLexer *lexer, char *word) {
    unsigned length = 0;

    while (is_word(lexer->lookahead)) {
        if (length < MAX_WORD - 1) word[length++] = (char)towlower(lexer->lookahead);
        advance(lexer);
    }

    word[length] = 0;
}

// These end at a `:` with nothing else
static bool is_statement(const char *word) {
    static const char *const WORDS[] = {
        "beep", "case", "cls", "do", "else", "end", "endif", "loop", "next", "print", "reset", "resume", "return", "scope",
        "sleep", "stop", "system", "troff", "tron", "wend", NULL,
    };

    return is_one_of(word, WORDS);
}

static bool is_access(const char *word) {
    static const char *const WORDS[] = {"private", "protected", "public", NULL};

    return is_one_of(word, WORDS);
}

// Up to the line of its `#endmacro`. Another one can be inside
static bool scan_macro_body(TSLexer *lexer) {
    bool has_text = false;
    unsigned depth = 0;

    while (!lexer->eof(lexer)) {
        lexer->mark_end(lexer);
        while (is_blank(lexer->lookahead)) advance(lexer);

        if (lexer->lookahead == '#') {
            char word[MAX_WORD];
            advance(lexer);
            while (is_blank(lexer->lookahead)) advance(lexer);
            scan_word(lexer, word);
            if (strcmp(word, "macro") == 0) depth++;
            if (strcmp(word, "endmacro") == 0 && depth-- == 0) break;
        }

        while (!lexer->eof(lexer) && lexer->lookahead != '\n') advance(lexer);
        if (!lexer->eof(lexer)) advance(lexer);
        lexer->mark_end(lexer);
        has_text = true;
    }

    return has_text && found(lexer, MACRO_BODY);
}

static bool scan_basic(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    if (valid[MACRO_BODY] && !valid[RECOVERY]) return scan_macro_body(lexer);

    while (is_blank(lexer->lookahead)) skip(lexer);

    if (lexer->eof(lexer)) {
        if (valid[RECOVERY]) return false;
        if (valid[END_OF_DIRECTIVE]) return found(lexer, END_OF_DIRECTIVE);
        return valid[END_OF_LINE] && found(lexer, END_OF_LINE);
    }

    if (lexer->lookahead == '\n') {
        if (!valid[END_OF_DIRECTIVE] && !valid[END_OF_LINE] && !valid[BLANK_LINE]) return false;
        advance(lexer);
        scanner->after_colon = false;
        if (valid[RECOVERY]) return found(lexer, END_OF_LINE);
        return found(lexer, valid[END_OF_DIRECTIVE] ? END_OF_DIRECTIVE : valid[END_OF_LINE] ? END_OF_LINE : BLANK_LINE);
    }

    if (lexer->lookahead == ':' && valid[COLON]) {
        advance(lexer);
        lexer->mark_end(lexer);
        while (is_blank(lexer->lookahead)) advance(lexer);
        // The bits of a field: `a as integer : 5`
        if (iswdigit(lexer->lookahead)) return false;
        scanner->after_colon = true;
        return found(lexer, COLON);
    }

    if (valid[RECOVERY] || !(valid[LABEL_NAME] || valid[ACCESS_NAME]) || scanner->after_colon) return false;
    if (!is_word(lexer->lookahead) || iswdigit(lexer->lookahead)) return false;

    char word[MAX_WORD];
    scan_word(lexer, word);
    if (lexer->lookahead != ':') return false;
    if (valid[ACCESS_NAME]) return is_access(word) && found(lexer, ACCESS_NAME);

    return !is_statement(word) && found(lexer, LABEL_NAME);
}

#define BASIC_SCANNER(name)                                                                                            \
    void *tree_sitter_##name##_external_scanner_create(void) { return ts_calloc(1, sizeof(Scanner)); }                 \
    void tree_sitter_##name##_external_scanner_destroy(void *payload) { ts_free(payload); }                            \
    unsigned tree_sitter_##name##_external_scanner_serialize(void *payload, char *buffer) {                            \
        buffer[0] = ((Scanner *)payload)->after_colon;                                                                 \
        return 1;                                                                                                      \
    }                                                                                                                  \
    void tree_sitter_##name##_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {       \
        ((Scanner *)payload)->after_colon = length > 0 && buffer[0];                                                   \
    }                                                                                                                  \
    bool tree_sitter_##name##_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {                \
        return scan_basic(payload, lexer, valid);                                                                      \
    }
