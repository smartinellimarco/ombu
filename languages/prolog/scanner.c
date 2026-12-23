#include "tree_sitter/parser.h"

#include <wctype.h>

enum Token {
  END,
  RECOVERING,
};

// The `.` that ends a clause has a blank or a comment after it. In any other place it is of a word.
bool tree_sitter_prolog_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  if (valid[RECOVERING] || !valid[END]) {
    return false;
  }

  while (iswspace(lexer->lookahead)) {
    lexer->advance(lexer, true);
  }

  if (lexer->lookahead != '.') {
    return false;
  }

  lexer->advance(lexer, false);
  lexer->mark_end(lexer);
  lexer->result_symbol = END;

  return lexer->eof(lexer) || iswspace(lexer->lookahead) || lexer->lookahead == '%';
}

void *tree_sitter_prolog_external_scanner_create(void) {
  return NULL;
}

void tree_sitter_prolog_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_prolog_external_scanner_serialize(void *payload, char *buffer) {
  return 0;
}

void tree_sitter_prolog_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}
