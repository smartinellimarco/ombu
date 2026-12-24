#include "tree_sitter/parser.h"

enum Token { BLOCK_COMMENT, IN_A_STRING };

void *tree_sitter_pest_external_scanner_create(void) { return 0; }

void tree_sitter_pest_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_pest_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_pest_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r' || c == '\n'; }

// A comment can have others inside
bool tree_sitter_pest_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  unsigned depth = 0;

  if (valid[IN_A_STRING]) {
    return false;
  }

  while (is_blank(lexer->lookahead)) {
    lexer->advance(lexer, true);
  }

  do {
    int32_t first = lexer->lookahead;

    if (lexer->eof(lexer) || (depth == 0 && first != '/')) {
      return false;
    }

    lexer->advance(lexer, false);

    if (first == '/' && lexer->lookahead == '*') {
      lexer->advance(lexer, false);
      depth++;
    } else if (first == '*' && lexer->lookahead == '/') {
      lexer->advance(lexer, false);
      depth--;
    } else if (depth == 0) {
      return false;
    }
  } while (depth > 0);

  lexer->result_symbol = BLOCK_COMMENT;

  return true;
}
