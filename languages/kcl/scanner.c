#include "tree_sitter/parser.h"
#include <stdlib.h>
#include <string.h>

enum Token { NEWLINE, INDENT, DEDENT, RECOVERING };

#define MAX 256

// The columns of the blocks that are open
typedef struct {
  uint16_t indents[MAX];
  unsigned length;
} Scanner;

void *tree_sitter_kcl_lang_external_scanner_create(void) { return calloc(1, sizeof(Scanner)); }

void tree_sitter_kcl_lang_external_scanner_destroy(void *payload) { free(payload); }

unsigned tree_sitter_kcl_lang_external_scanner_serialize(void *payload, char *buffer) {
  Scanner *scanner = payload;
  unsigned size = scanner->length * sizeof(uint16_t);

  memcpy(buffer, scanner->indents, size);

  return size;
}

void tree_sitter_kcl_lang_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
  Scanner *scanner = payload;

  scanner->length = length / sizeof(uint16_t);
  memcpy(scanner->indents, buffer, length);
}

bool tree_sitter_kcl_lang_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  Scanner *scanner = payload;
  bool is_new_line = false;
  bool has_comment = false;
  unsigned column = 0;
  unsigned comment_column = 0;

  lexer->mark_end(lexer);

  // Up to what comes next, over the empty lines and the ones with a comment
  for (;;) {
    if (lexer->lookahead == '\n') {
      is_new_line = true;
      column = 0;
    } else if (lexer->lookahead == ' ') {
      column++;
    } else if (lexer->lookahead == '\t') {
      column += 8 - column % 8;
    } else if (lexer->lookahead == '#') {
      if (is_new_line && !has_comment) {
        has_comment = true;
        comment_column = column;
      }

      while (lexer->lookahead != '\n' && !lexer->eof(lexer)) {
        lexer->advance(lexer, false);
      }

      continue;
    } else if (lexer->lookahead != '\r') {
      break;
    }

    lexer->advance(lexer, false);
  }

  if (lexer->eof(lexer)) {
    is_new_line = true;
    column = 0;
  }

  if (!is_new_line) {
    return false;
  }

  unsigned indent = scanner->length > 0 ? scanner->indents[scanner->length - 1] : 0;

  // In a broken line the blocks go on: a row ends with its line, and that has to have a size to count
  if (valid[RECOVERING] && column == indent) {
    lexer->mark_end(lexer);
  }

  if (valid[RECOVERING] && column < indent) {
    scanner->length--;
    lexer->result_symbol = DEDENT;

    return true;
  }

  if (valid[INDENT] && column > indent && scanner->length < MAX) {
    scanner->indents[scanner->length++] = column;
    lexer->result_symbol = INDENT;

    return true;
  }

  if (valid[NEWLINE]) {
    lexer->result_symbol = NEWLINE;

    return true;
  }

  // A comment as deep as a block is still of it
  if (valid[DEDENT] && column < indent && !(has_comment && comment_column >= indent)) {
    scanner->length--;
    lexer->result_symbol = DEDENT;

    return true;
  }

  return false;
}
