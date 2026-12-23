#include "tree_sitter/parser.h"

enum Token { WORDS };

static bool is_of_name(int32_t c) { return c != '@' && c != '#' && c != '~' && c != '{' && c != '}' && c != '\n'; }

bool tree_sitter_cooklang_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  if (!valid[WORDS] || lexer->lookahead == ' ' || lexer->lookahead == '{') {
    return false;
  }

  while (!lexer->eof(lexer) && is_of_name(lexer->lookahead)) {
    lexer->advance(lexer, false);
  }

  lexer->mark_end(lexer);
  lexer->result_symbol = WORDS;

  return lexer->lookahead == '{';
}

void *tree_sitter_cooklang_external_scanner_create(void) { return NULL; }

void tree_sitter_cooklang_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_cooklang_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_cooklang_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}
