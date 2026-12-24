#include "tree_sitter/parser.h"

enum Token { BLOCK_COMMENT, NEWLINE, IN_A_STRING };

void *tree_sitter_supercollider_external_scanner_create(void) { return 0; }

void tree_sitter_supercollider_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_supercollider_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_supercollider_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r'; }

// What a line starts with that goes on from the one before: `.play`, `+ 1`, `= 2`
static bool goes_on(TSLexer *lexer) {
  switch (lexer->lookahead) {
    case '.':
    case ',':
    case ';':
    case '=':
    case '?':
    case '*':
    case '/':
    case '<':
    case '>':
    case '|':
    case '&':
    case '%':
    case '@':
    case '!':
      return true;
    default:
      return false;
  }
}

// A comment can have others inside
static bool scan_block_comment(TSLexer *lexer) {
  unsigned depth = 1;

  while (depth > 0) {
    int32_t last = lexer->lookahead;

    if (lexer->eof(lexer)) {
      return false;
    }

    lexer->advance(lexer, false);

    if (last == '/' && lexer->lookahead == '*') {
      lexer->advance(lexer, false);
      depth++;
    }

    if (last == '*' && lexer->lookahead == '/') {
      lexer->advance(lexer, false);
      depth--;
    }
  }

  lexer->mark_end(lexer);
  lexer->result_symbol = BLOCK_COMMENT;

  return true;
}

// The end of a line where nothing is open, unless the next one goes on
static bool scan_newline(TSLexer *lexer) {
  lexer->mark_end(lexer);
  lexer->result_symbol = NEWLINE;

  while (lexer->lookahead == '\n' || is_blank(lexer->lookahead)) {
    lexer->advance(lexer, true);
  }

  if (lexer->lookahead != '/') {
    return lexer->eof(lexer) || !goes_on(lexer);
  }

  lexer->advance(lexer, false);

  return lexer->lookahead == '/' || lexer->lookahead == '*';
}

bool tree_sitter_supercollider_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  if (valid[IN_A_STRING]) {
    return false;
  }

  while (is_blank(lexer->lookahead)) {
    lexer->advance(lexer, true);
  }

  if (valid[NEWLINE] && (lexer->lookahead == '\n' || lexer->eof(lexer))) {
    return scan_newline(lexer);
  }

  while (is_blank(lexer->lookahead) || lexer->lookahead == '\n') {
    lexer->advance(lexer, true);
  }

  if (lexer->lookahead != '/') {
    return false;
  }

  lexer->advance(lexer, false);

  if (lexer->lookahead != '*') {
    return false;
  }

  lexer->advance(lexer, false);

  return scan_block_comment(lexer);
}
