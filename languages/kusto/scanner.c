#include "tree_sitter/parser.h"

enum Token { BLANK_LINE, COMMAND_NAME, RECOVERING };

static bool is_letter(int32_t c) { return c >= 'a' && c <= 'z'; }

// A command starts a line with a `.`, as what goes on with the line above does, so it is one only below a
// blank line. It has no end of its own either.
bool tree_sitter_kusto_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  if (valid[RECOVERING] || (!valid[BLANK_LINE] && !valid[COMMAND_NAME])) {
    return false;
  }

  unsigned lines = 0;

  lexer->mark_end(lexer);

  while (lexer->lookahead == ' ' || lexer->lookahead == '\t' || lexer->lookahead == '\r' || lexer->lookahead == '\n') {
    lines += lexer->lookahead == '\n';
    lexer->advance(lexer, true);
  }

  if (lines < 2) {
    return false;
  }

  if (valid[BLANK_LINE]) {
    lexer->result_symbol = BLANK_LINE;

    return true;
  }

  if (lexer->lookahead != '.') {
    return false;
  }

  lexer->advance(lexer, false);

  if (!is_letter(lexer->lookahead)) {
    return false;
  }

  while (is_letter(lexer->lookahead) || lexer->lookahead == '-') {
    lexer->advance(lexer, false);
  }

  lexer->mark_end(lexer);
  lexer->result_symbol = COMMAND_NAME;

  return true;
}

void *tree_sitter_kusto_external_scanner_create(void) { return NULL; }

void tree_sitter_kusto_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_kusto_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_kusto_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}
