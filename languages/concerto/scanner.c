#include "tree_sitter/parser.h"

#include <wctype.h>

// The path of an import goes up to its last point: `a.b@1.0.0-c.1` in `a.b@1.0.0-c.1.D`

static bool is_of_path(int32_t c) {
  return iswalnum(c) || c > 127 || c == '$' || c == '_' || c == '.' || c == '@' || c == '+' ||
         c == '-';
}

void *tree_sitter_concerto_external_scanner_create(void) { return NULL; }

void tree_sitter_concerto_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_concerto_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_concerto_external_scanner_deserialize(void *payload, const char *buffer,
                                                       unsigned length) {}

bool tree_sitter_concerto_external_scanner_scan(void *payload, TSLexer *lexer,
                                                const bool *valid_symbols) {
  while (iswspace(lexer->lookahead)) {
    lexer->advance(lexer, true);
  }

  if (iswdigit(lexer->lookahead) || lexer->lookahead == '.') {
    return false;
  }

  bool has_point = false;

  while (is_of_path(lexer->lookahead)) {
    if (lexer->lookahead == '.') {
      lexer->mark_end(lexer);
      has_point = true;
    }

    lexer->advance(lexer, false);
  }

  lexer->result_symbol = 0;

  return has_point;
}
