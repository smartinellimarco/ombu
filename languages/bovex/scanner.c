#include "tree_sitter/parser.h"

enum Token { COMMENT, LAYOUT_COMMENT, TEXT, STRING_TEXT, RECOVERING };

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r' || c == '\n'; }

static void next(TSLexer *lexer) { lexer->advance(lexer, false); }

// Up to the bracket that closes it. A comment can have others in it.
static bool nested(TSLexer *lexer, int32_t open, int32_t close) {
  unsigned depth = 1;

  while (depth > 0 && !lexer->eof(lexer)) {
    int32_t last = lexer->lookahead;

    next(lexer);

    if (last == open && lexer->lookahead == '*') {
      depth++;
      next(lexer);
    } else if (last == '*' && lexer->lookahead == close) {
      depth--;
      next(lexer);
    }
  }

  lexer->mark_end(lexer);

  return true;
}

static bool layout(TSLexer *lexer, const bool *valid) {
  bool has_text = false;

  while (!lexer->eof(lexer) && lexer->lookahead != '[' && lexer->lookahead != ']') {
    has_text = true;
    next(lexer);
  }

  lexer->mark_end(lexer);
  lexer->result_symbol = TEXT;

  if (has_text || lexer->lookahead != '[') {
    return has_text;
  }

  next(lexer);

  if (lexer->lookahead != '*') {
    return false;
  }

  next(lexer);
  lexer->result_symbol = LAYOUT_COMMENT;

  return valid[LAYOUT_COMMENT] && nested(lexer, '[', ']');
}

// It starts no comment, whatever it has.
static bool string_text(TSLexer *lexer) {
  bool has_text = false;

  while (!lexer->eof(lexer) && lexer->lookahead != '"' && lexer->lookahead != '\\' && lexer->lookahead != '\r' &&
         lexer->lookahead != '\n') {
    has_text = true;
    next(lexer);
  }

  lexer->mark_end(lexer);
  lexer->result_symbol = STRING_TEXT;

  return has_text;
}

bool tree_sitter_bovex_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  if (valid[STRING_TEXT] && !valid[RECOVERING]) {
    return string_text(lexer);
  }

  if (valid[TEXT] && !valid[RECOVERING]) {
    return layout(lexer, valid);
  }

  while (is_blank(lexer->lookahead)) {
    lexer->advance(lexer, true);
  }

  if (!valid[COMMENT] || lexer->lookahead != '(') {
    return false;
  }

  next(lexer);

  if (lexer->lookahead != '*') {
    return false;
  }

  next(lexer);
  lexer->result_symbol = COMMENT;

  return nested(lexer, '(', ')');
}

void *tree_sitter_bovex_external_scanner_create(void) { return NULL; }

void tree_sitter_bovex_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_bovex_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_bovex_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}
