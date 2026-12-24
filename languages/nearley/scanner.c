#include "tree_sitter/parser.h"

#include <wctype.h>

// Where a rule ends: before the name of another one, which is what an arrow goes after, before a directive and at the
// end of the file.

enum { END_OF_RULE, RECOVERY };

static bool is_word(int32_t c) { return iswalnum(c) || c == '_' || c == '?' || c == '+'; }

static void skip(TSLexer *lexer) { lexer->advance(lexer, true); }

static void skip_blanks(TSLexer *lexer) {
    while (iswspace(lexer->lookahead)) skip(lexer);

    while (lexer->lookahead == '#') {
        while (!lexer->eof(lexer) && lexer->lookahead != '\n') skip(lexer);
        while (iswspace(lexer->lookahead)) skip(lexer);
    }
}

static bool is_arrow(TSLexer *lexer) {
    if (lexer->lookahead != '-' && lexer->lookahead != '=') return false;
    while (lexer->lookahead == '-' || lexer->lookahead == '=') skip(lexer);

    return lexer->lookahead == '>';
}

static bool starts_rule(TSLexer *lexer) {
    if (!is_word(lexer->lookahead)) return false;
    while (is_word(lexer->lookahead)) skip(lexer);

    // a[B, C] ->
    if (lexer->lookahead == '[') {
        skip(lexer);
        while (is_word(lexer->lookahead) || lexer->lookahead == ',' || iswspace(lexer->lookahead)) skip(lexer);
        if (lexer->lookahead != ']') return false;
        skip(lexer);
    }

    skip_blanks(lexer);

    return is_arrow(lexer);
}

void *tree_sitter_nearley_external_scanner_create(void) { return NULL; }
void tree_sitter_nearley_external_scanner_destroy(void *payload) {}
unsigned tree_sitter_nearley_external_scanner_serialize(void *payload, char *buffer) { return 0; }
void tree_sitter_nearley_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}

bool tree_sitter_nearley_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
    if (!valid[END_OF_RULE] || valid[RECOVERY]) return false;

    lexer->mark_end(lexer);
    skip_blanks(lexer);
    lexer->result_symbol = END_OF_RULE;

    return lexer->eof(lexer) || lexer->lookahead == '@' || starts_rule(lexer);
}
