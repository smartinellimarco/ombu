#include "tree_sitter/parser.h"

#include <wctype.h>

// `(* a (* b *) *)`

enum { COMMENT };

void *tree_sitter_hol_external_scanner_create(void) {
    return NULL;
}

void tree_sitter_hol_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_hol_external_scanner_serialize(void *payload, char *buffer) {
    return 0;
}

void tree_sitter_hol_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}

static void advance(TSLexer *lexer) {
    lexer->advance(lexer, false);
}

bool tree_sitter_hol_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
    unsigned depth = 0;

    while (iswspace(lexer->lookahead)) {
        lexer->advance(lexer, true);
    }

    lexer->result_symbol = COMMENT;

    do {
        int32_t c = lexer->lookahead;

        if (lexer->eof(lexer) || (depth == 0 && c != '(')) {
            return false;
        }

        advance(lexer);

        if (c == '(' && lexer->lookahead == '*') {
            advance(lexer);
            depth++;

            // `(*)` is a sign in brackets
            if (depth == 1 && lexer->lookahead == ')') {
                return false;
            }
        } else if (c == '*' && lexer->lookahead == ')') {
            advance(lexer);
            depth--;
        } else if (depth == 0) {
            return false;
        }
    } while (depth > 0);

    return true;
}
