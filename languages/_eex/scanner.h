// What a piece of code does, as the compiler of EEx tells it: by its first token and its last one.
//
// https://github.com/elixir-lang/elixir/blob/main/lib/eex/lib/eex/compiler.ex

#include "tree_sitter/parser.h"

#include <string.h>
#include <wctype.h>

enum {
    // What the code of the tag that follows does
    IS_ALONE,
    IS_START,
    IS_MIDDLE,
    IS_END,

    CODE,
    RECOVERING,
    EEX_TOKENS,
};

typedef enum {
    OTHER,
    DO,
    ARROW,
    CLAUSE,
} Last;

#define WORD 16

static inline bool is_word(int32_t c) {
    return iswalnum(c) || c == '_' || c == '?' || c == '!' || c > 127;
}

static inline bool is_one_of(const char *word, const char *const *words) {
    for (; *words; words++) {
        if (strcmp(word, *words) == 0) {
            return true;
        }
    }

    return false;
}

static inline void take(TSLexer *lexer) {
    lexer->advance(lexer, false);
}

static inline void take_word(TSLexer *lexer, char *word) {
    unsigned length = 0;

    while (is_word(lexer->lookahead) && !lexer->eof(lexer)) {
        if (length < WORD - 1) {
            word[length++] = lexer->lookahead > 127 ? '?' : (char)lexer->lookahead;
        }

        take(lexer);
    }

    word[length] = 0;
}

// Up to its `%>`, from after its `<%`
static inline int what_it_does(TSLexer *lexer) {
    static const char *const CLAUSES[] = {"after", "catch", "else", "rescue", NULL};

    Last last = OTHER;
    int32_t before = 0;
    bool is_first = true;
    bool is_end = false;
    bool has_fn = false;
    bool in_string = false;
    bool in_comment = false;

    while (!lexer->eof(lexer)) {
        int32_t c = lexer->lookahead;

        if (is_word(c) && !in_string && !in_comment) {
            char word[WORD];
            take_word(lexer, word);

            // `?"` is a character
            if (strcmp(word, "?") == 0) {
                take(lexer);
            }

            bool is_name = before == ':' || before == '.' || before == '@' || lexer->lookahead == ':';
            bool is_do = !is_name && strcmp(word, "do") == 0;
            bool is_closing = !is_name && strcmp(word, "end") == 0;
            bool is_clause = !is_name && is_one_of(word, CLAUSES);

            last = is_do ? DO : is_clause ? CLAUSE : OTHER;
            is_end = is_end || (is_first && is_closing);
            has_fn = !is_closing && (has_fn || (!is_name && strcmp(word, "fn") == 0));
            is_first = false;
            before = 'a';
            continue;
        }

        take(lexer);

        if (c == '%' && lexer->lookahead == '>') {
            break;
        }

        if (in_comment) {
            in_comment = c != '\n';
        } else if (in_string) {
            in_string = c != '"';

            if (c == '\\' && lexer->lookahead != '%') {
                take(lexer);
            }
        } else if (c == '#') {
            in_comment = true;
        } else if (iswspace(c)) {
            before = c;
        } else {
            in_string = c == '"';
            last = c == '>' && before == '-' ? ARROW : OTHER;
            is_first = is_first && (c == ')' || c == ']' || c == '}');
            before = c;
        }
    }

    if (is_end) {
        return last == DO || last == ARROW ? IS_MIDDLE : IS_END;
    }

    if (last == DO || (last == ARROW && has_fn)) {
        return IS_START;
    }

    return last == ARROW || last == CLAUSE ? IS_MIDDLE : IS_ALONE;
}

// Before a `<%`, and it has nothing: it only looks at what comes. The `<` was already seen.
static inline bool scan_what_it_does(TSLexer *lexer) {
    if (lexer->lookahead != '%') {
        return false;
    }

    lexer->advance(lexer, false);

    if (lexer->lookahead == '%' || lexer->lookahead == '#' || lexer->lookahead == '!') {
        return false;
    }

    if (lexer->lookahead == '=' || lexer->lookahead == '/' || lexer->lookahead == '|') {
        lexer->advance(lexer, false);
    }

    lexer->result_symbol = what_it_does(lexer);

    return true;
}

static inline bool scan_code(TSLexer *lexer) {
    bool has_code = false;

    while (!lexer->eof(lexer)) {
        int32_t c = lexer->lookahead;
        lexer->advance(lexer, false);

        if (c == '%' && lexer->lookahead == '>') {
            break;
        }

        lexer->mark_end(lexer);
        has_code = has_code || !iswspace(c);
    }

    lexer->result_symbol = CODE;

    return has_code;
}

static inline bool scan_eex(TSLexer *lexer, const bool *valid) {
    if (valid[CODE]) {
        return scan_code(lexer);
    }

    while (iswspace(lexer->lookahead)) {
        lexer->advance(lexer, true);
    }

    bool is_tag = valid[IS_ALONE] || valid[IS_START] || valid[IS_MIDDLE] || valid[IS_END];

    if (!is_tag || lexer->lookahead != '<') {
        return false;
    }

    lexer->mark_end(lexer);
    lexer->advance(lexer, false);

    return scan_what_it_does(lexer);
}

#define EEX_SCANNER(name)                                                                                \
    void *tree_sitter_##name##_external_scanner_create(void) { return NULL; }                            \
                                                                                                         \
    void tree_sitter_##name##_external_scanner_destroy(void *payload) {}                                 \
                                                                                                         \
    unsigned tree_sitter_##name##_external_scanner_serialize(void *payload, char *buffer) { return 0; }  \
                                                                                                         \
    void tree_sitter_##name##_external_scanner_deserialize(void *payload, const char *buffer,            \
                                                           unsigned length) {}                           \
                                                                                                         \
    bool tree_sitter_##name##_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid)
