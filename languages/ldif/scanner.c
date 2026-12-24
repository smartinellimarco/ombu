#include "tree_sitter/parser.h"

enum Token { LINE, GAP };

void *tree_sitter_ldif_external_scanner_create(void) { return 0; }

void tree_sitter_ldif_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_ldif_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_ldif_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}

static void skip_blanks(TSLexer *lexer) {
  while (lexer->lookahead == ' ' || lexer->lookahead == '\t' || lexer->lookahead == '\r') {
    lexer->advance(lexer, false);
  }
}

// The end of a line, and the empty ones that divide the paragraphs
bool tree_sitter_ldif_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  unsigned lines = 0;
  bool is_folded = false;

  skip_blanks(lexer);

  while (lexer->lookahead == '\n') {
    lexer->advance(lexer, false);
    lexer->mark_end(lexer);
    lines++;

    is_folded = lexer->lookahead == ' ';
    skip_blanks(lexer);
  }

  bool is_end = lexer->eof(lexer);

  if (lines == 0 || (lines == 1 && is_folded && !is_end)) {
    return false;
  }

  lexer->result_symbol = lines == 1 && !is_end ? LINE : GAP;

  return valid[lexer->result_symbol];
}
