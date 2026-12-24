#include "tree_sitter/parser.h"

// The end of the file, with blanks before it or not. `symbol` is where `_file_end` is in the externals.
static bool scan_file_end(TSLexer *lexer, const bool *valid, TSSymbol symbol) {
  while (valid[symbol] && (lexer->lookahead == ' ' || lexer->lookahead == '\t' || lexer->lookahead == '\r')) {
    lexer->advance(lexer, true);
  }

  lexer->result_symbol = symbol;
  return valid[symbol] && lexer->eof(lexer);
}

// The whole scanner of a grammar that needs nothing else of one
#define ONLY_FILE_END(language)                                                                                  \
  void *tree_sitter_##language##_external_scanner_create(void) { return 0; }                                     \
  void tree_sitter_##language##_external_scanner_destroy(void *payload) {}                                       \
  unsigned tree_sitter_##language##_external_scanner_serialize(void *payload, char *buffer) { return 0; }        \
  void tree_sitter_##language##_external_scanner_deserialize(void *payload, const char *buffer, unsigned size) {} \
  bool tree_sitter_##language##_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {        \
    return scan_file_end(lexer, valid, 0);                                                                       \
  }
