#include "tree_sitter/parser.h"

enum Token { INLINE_DESCRIPTION, MARGIN, NO_MARGIN };

void *tree_sitter_javadoc_external_scanner_create(void) { return 0; }

void tree_sitter_javadoc_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_javadoc_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_javadoc_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r'; }

// All up to the `}` that closes what is open
static bool scan_inline_description(TSLexer *lexer) {
  unsigned depth = 0;
  bool any = false;

  while (!lexer->eof(lexer)) {
    if (lexer->lookahead == '{') {
      depth++;
    }

    if (lexer->lookahead == '}') {
      if (depth == 0) {
        lexer->result_symbol = INLINE_DESCRIPTION;
        return any;
      }

      depth--;
    }

    lexer->advance(lexer, false);
    any = true;
  }

  return false;
}

// The stars at the start of a line. The `*` of a last `*/` isn't one of them
static bool scan_margin(TSLexer *lexer) {
  bool at_start = false;

  while (is_blank(lexer->lookahead) || lexer->lookahead == '\n') {
    at_start = at_start || lexer->lookahead == '\n';
    lexer->advance(lexer, true);
  }

  if (!at_start || lexer->lookahead != '*') {
    return false;
  }

  bool any = false;

  while (lexer->lookahead == '*') {
    lexer->mark_end(lexer);
    lexer->advance(lexer, false);

    if (lexer->lookahead != '/') {
      lexer->mark_end(lexer);
      any = true;
    }
  }

  lexer->result_symbol = MARGIN;

  return any;
}

bool tree_sitter_javadoc_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  bool recovering = valid[INLINE_DESCRIPTION] && valid[NO_MARGIN];

  if (valid[INLINE_DESCRIPTION] && !recovering) {
    return scan_inline_description(lexer);
  }

  return valid[MARGIN] && (recovering || !valid[NO_MARGIN]) && scan_margin(lexer);
}
