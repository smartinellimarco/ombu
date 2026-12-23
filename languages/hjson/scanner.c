#include "tree_sitter/parser.h"
#include <string.h>

enum Token { UNQUOTED_STRING, NUMBER, TRUE, FALSE, NIL, MULTILINE_STRING };

static bool is_digit(int32_t c) { return c >= '0' && c <= '9'; }

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r'; }

static bool is_sign(int32_t c) { return c < 128 && strchr("{}[],:\"#", (char)c) != NULL; }

static void next(TSLexer *lexer) { lexer->advance(lexer, false); }

static bool digits(TSLexer *lexer) {
  bool has_one = is_digit(lexer->lookahead);

  while (is_digit(lexer->lookahead)) {
    next(lexer);
  }

  return has_one;
}

static bool number(TSLexer *lexer) {
  if (lexer->lookahead == '-') {
    next(lexer);
  }

  if (!digits(lexer)) {
    return false;
  }

  if (lexer->lookahead == '.') {
    next(lexer);

    if (!digits(lexer)) {
      return false;
    }
  }

  if (lexer->lookahead == 'e' || lexer->lookahead == 'E') {
    next(lexer);

    if (lexer->lookahead == '+' || lexer->lookahead == '-') {
      next(lexer);
    }

    return digits(lexer);
  }

  return true;
}

static bool word(TSLexer *lexer, const char *text) {
  while (*text != 0 && lexer->lookahead == *text) {
    next(lexer);
    text++;
  }

  return *text == 0;
}

// Whether a literal ends here, and isn't the start of a text.
static bool is_end(TSLexer *lexer) {
  while (is_blank(lexer->lookahead)) {
    next(lexer);
  }

  switch (lexer->lookahead) {
  case '\n':
  case ',':
  case ']':
  case '}':
  case '#':
    return true;
  case '/':
    next(lexer);

    return lexer->lookahead == '/' || lexer->lookahead == '*';
  default:
    return lexer->eof(lexer);
  }
}

static bool literal(TSLexer *lexer, enum Token *kind) {
  switch (lexer->lookahead) {
  case 't':
    *kind = TRUE;

    return word(lexer, "true");
  case 'f':
    *kind = FALSE;

    return word(lexer, "false");
  case 'n':
    *kind = NIL;

    return word(lexer, "null");
  default:
    *kind = NUMBER;

    return number(lexer);
  }
}

static bool unquoted_string(TSLexer *lexer) {
  while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
    bool is_text = !is_blank(lexer->lookahead);

    next(lexer);

    if (is_text) {
      lexer->mark_end(lexer);
    }
  }

  lexer->result_symbol = UNQUOTED_STRING;

  return true;
}

// Three quotes on each side.
static bool multiline_string(TSLexer *lexer) {
  if (!word(lexer, "'''")) {
    return false;
  }

  unsigned quotes = 0;

  while (!lexer->eof(lexer) && quotes < 3) {
    quotes = lexer->lookahead == '\'' ? quotes + 1 : 0;
    next(lexer);
  }

  lexer->mark_end(lexer);
  lexer->result_symbol = MULTILINE_STRING;

  return quotes == 3;
}

bool tree_sitter_hjson_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  while (is_blank(lexer->lookahead) || lexer->lookahead == '\n') {
    lexer->advance(lexer, true);
  }

  if (!valid[NUMBER] || lexer->eof(lexer) || is_sign(lexer->lookahead)) {
    return false;
  }

  if (lexer->lookahead == '\'') {
    return multiline_string(lexer);
  }

  if (lexer->lookahead == '/') {
    next(lexer);

    if (lexer->lookahead == '/' || lexer->lookahead == '*') {
      return false;
    }
  }

  enum Token kind;
  bool is_literal = literal(lexer, &kind);

  lexer->mark_end(lexer);

  if (is_literal && is_end(lexer)) {
    lexer->result_symbol = kind;

    return true;
  }

  return valid[UNQUOTED_STRING] && unquoted_string(lexer);
}

void *tree_sitter_hjson_external_scanner_create(void) { return NULL; }

void tree_sitter_hjson_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_hjson_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_hjson_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}
