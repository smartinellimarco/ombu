// What `_c.h` scans, and raw strings: `R"x(...)x"`

#define C_PLUS_PLUS

#include "_c.h"

enum { RAW_STRING_DELIMITER = C_TOKENS, RAW_STRING_CONTENT };

// https://eel.is/c++draft/lex.string#2
#define MAX_DELIMITER 16

typedef struct {
    Conditionals conditionals;
    uint8_t length;
    int32_t delimiter[MAX_DELIMITER];
} Cpp;

static bool scan_opening_delimiter(Cpp *cpp, TSLexer *lexer) {
    cpp->length = 0;

    while (lexer->lookahead != '(') {
        if (cpp->length == MAX_DELIMITER || lexer->eof(lexer) || is_one_of(lexer, " \t\r\n\\)\"")) {
            return false;
        }

        cpp->delimiter[cpp->length++] = lexer->lookahead;
        next(lexer);
    }

    return cpp->length > 0;
}

static bool scan_closing_delimiter(Cpp *cpp, TSLexer *lexer) {
    for (unsigned i = 0; i < cpp->length; i++) {
        if (lexer->lookahead != cpp->delimiter[i]) {
            return false;
        }

        next(lexer);
    }

    cpp->length = 0;

    return true;
}

static bool scan_raw_content(Cpp *cpp, TSLexer *lexer) {
    lexer->result_symbol = RAW_STRING_CONTENT;

    while (!lexer->eof(lexer)) {
        lexer->mark_end(lexer);

        bool closes = lexer->lookahead == ')';
        unsigned at = 0;

        next(lexer);

        while (closes && at < cpp->length && lexer->lookahead == cpp->delimiter[at]) {
            at++;
            next(lexer);
        }

        if (closes && at == cpp->length && lexer->lookahead == '"') {
            return true;
        }
    }

    lexer->mark_end(lexer);

    return true;
}

static bool scan_cpp(Cpp *cpp, TSLexer *lexer, const bool *valid) {
    if (valid[RAW_STRING_DELIMITER] && !valid[RECOVERING]) {
        lexer->result_symbol = RAW_STRING_DELIMITER;
        return cpp->length > 0 ? scan_closing_delimiter(cpp, lexer) : scan_opening_delimiter(cpp, lexer);
    }

    if (valid[RAW_STRING_CONTENT] && !valid[RECOVERING]) {
        return scan_raw_content(cpp, lexer);
    }

    return scan_c(&cpp->conditionals, lexer, valid);
}

static unsigned write_cpp(const Cpp *cpp, char *buffer) {
    unsigned at = write_conditionals(&cpp->conditionals, buffer);

    buffer[at++] = (char)cpp->length;
    memcpy(&buffer[at], cpp->delimiter, cpp->length * sizeof(int32_t));

    return at + cpp->length * sizeof(int32_t);
}

static void read_cpp(Cpp *cpp, const char *buffer, unsigned length) {
    unsigned at = read_conditionals(&cpp->conditionals, buffer, length);

    cpp->length = length > 0 ? (uint8_t)buffer[at++] : 0;
    memcpy(cpp->delimiter, &buffer[at], cpp->length * sizeof(int32_t));
}

#define CPP_SCANNER(language)                                                                                     \
    void *tree_sitter_##language##_external_scanner_create(void) { return ts_calloc(1, sizeof(Cpp)); }            \
                                                                                                                  \
    void tree_sitter_##language##_external_scanner_destroy(void *payload) { ts_free(payload); }                   \
                                                                                                                  \
    unsigned tree_sitter_##language##_external_scanner_serialize(void *payload, char *buffer) {                   \
        return write_cpp(payload, buffer);                                                                        \
    }                                                                                                             \
                                                                                                                  \
    void tree_sitter_##language##_external_scanner_deserialize(void *payload, const char *buffer, unsigned n) {   \
        read_cpp(payload, buffer, n);                                                                             \
    }                                                                                                             \
                                                                                                                  \
    bool tree_sitter_##language##_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {       \
        return scan_cpp(payload, lexer, valid);                                                                   \
    }
