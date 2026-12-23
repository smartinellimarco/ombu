#include "tree_sitter/parser.h"

enum Token { LINE_END, RECOVERING };

// A directive ends with its line, or with the file.
bool tree_sitter_idl_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  if (!valid[LINE_END] || valid[RECOVERING]) {
    return false;
  }

  while (lexer->lookahead == ' ' || lexer->lookahead == '\t' || lexer->lookahead == '\r') {
    lexer->advance(lexer, true);
  }

  lexer->result_symbol = LINE_END;

  return lexer->lookahead == '\n' || lexer->eof(lexer);
}

void *tree_sitter_idl_external_scanner_create(void) { return 0; }

void tree_sitter_idl_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_idl_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_idl_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}
