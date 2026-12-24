#include "tree_sitter/parser.h"
#include <stdlib.h>
#include <string.h>

enum Token { START, BODY, END };

#define MAX 128

// The word that ends the heredoc that is open
typedef struct {
  char word[MAX];
  unsigned length;
} Scanner;

static bool is_word(int32_t c) {
  return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == '_' || c == '-';
}

static void skip_blanks(TSLexer *lexer, bool is_skipped) {
  while (lexer->lookahead == ' ' || lexer->lookahead == '\t' || lexer->lookahead == '\r') {
    lexer->advance(lexer, is_skipped);
  }
}

static bool scan_start(Scanner *scanner, TSLexer *lexer) {
  skip_blanks(lexer, true);

  for (unsigned i = 0; i < 2; i++) {
    if (lexer->lookahead != '<') {
      return false;
    }

    lexer->advance(lexer, false);
  }

  unsigned length = 0;

  while (is_word(lexer->lookahead) && length < MAX) {
    scanner->word[length++] = lexer->lookahead;
    lexer->advance(lexer, false);
  }

  if (length == 0 || (lexer->lookahead != '\n' && lexer->lookahead != '\r')) {
    return false;
  }

  scanner->length = length;
  lexer->result_symbol = START;

  return true;
}

// Whether the line ends the text, leaving the lexer after its word
static bool scan_word(Scanner *scanner, TSLexer *lexer) {
  for (unsigned i = 0; i < scanner->length; i++) {
    if (lexer->lookahead != scanner->word[i]) {
      return false;
    }

    lexer->advance(lexer, false);
  }

  return !is_word(lexer->lookahead);
}

static bool scan_body(Scanner *scanner, TSLexer *lexer, bool can_be_body) {
  skip_blanks(lexer, true);

  if (lexer->lookahead == '\n') {
    lexer->advance(lexer, true);
    skip_blanks(lexer, true);
  }

  if (scan_word(scanner, lexer)) {
    lexer->mark_end(lexer);
    lexer->result_symbol = END;
    scanner->length = 0;

    return true;
  }

  while (can_be_body && !lexer->eof(lexer)) {
    while (lexer->lookahead != '\n' && !lexer->eof(lexer)) {
      lexer->advance(lexer, false);
    }

    lexer->mark_end(lexer);
    lexer->advance(lexer, false);
    skip_blanks(lexer, false);

    if (scan_word(scanner, lexer)) {
      lexer->result_symbol = BODY;

      return true;
    }
  }

  return false;
}

#define CADDYFILE_SCANNER(name)                                                                                \
  void *tree_sitter_##name##_external_scanner_create(void) { return calloc(1, sizeof(Scanner)); }              \
                                                                                                               \
  void tree_sitter_##name##_external_scanner_destroy(void *payload) { free(payload); }                         \
                                                                                                               \
  unsigned tree_sitter_##name##_external_scanner_serialize(void *payload, char *buffer) {                      \
    Scanner *scanner = payload;                                                                                \
                                                                                                               \
    memcpy(buffer, scanner->word, scanner->length);                                                            \
                                                                                                               \
    return scanner->length;                                                                                    \
  }                                                                                                            \
                                                                                                               \
  void tree_sitter_##name##_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) { \
    Scanner *scanner = payload;                                                                                \
                                                                                                               \
    scanner->length = length;                                                                                  \
    memcpy(scanner->word, buffer, length);                                                                     \
  }                                                                                                            \
                                                                                                               \
  bool tree_sitter_##name##_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {          \
    Scanner *scanner = payload;                                                                                \
                                                                                                               \
    if (valid[END] && scanner->length > 0) {                                                                   \
      return scan_body(scanner, lexer, valid[BODY]);                                                           \
    }                                                                                                          \
                                                                                                               \
    return valid[START] && scan_start(scanner, lexer);                                                         \
  }
