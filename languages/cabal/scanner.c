#include "tree_sitter/alloc.h"
#include "tree_sitter/array.h"
#include "tree_sitter/parser.h"
#include <string.h>

enum Token { NEWLINE, CONTINUE, INDENT, DEDENT, COMMENT, RECOVERING };

// The columns of the blocks that are open, and how many of them the next line has closed.
typedef struct {
  Array(uint16_t) columns;
  uint8_t closed;
} Scanner;

static uint16_t top(const Scanner *scanner) {
  return scanner->columns.size == 0 ? 0 : *array_back(&scanner->columns);
}

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r' || c == '\n' || c == '\f'; }

static bool skip_blanks(TSLexer *lexer) {
  bool is_other_line = lexer->get_column(lexer) == 0;

  while (is_blank(lexer->lookahead)) {
    is_other_line |= lexer->lookahead == '\n';
    lexer->advance(lexer, true);
  }

  return is_other_line;
}

// A line that starts with `--` is a comment, and `--` is nothing special after that.
static bool skip_comment(TSLexer *lexer) {
  if (lexer->lookahead != '-') {
    return false;
  }

  lexer->advance(lexer, false);

  if (lexer->lookahead != '-') {
    return false;
  }

  while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
    lexer->advance(lexer, false);
  }

  return true;
}

// Where the next line that says something starts, or -1 at the end.
static int32_t next_column(TSLexer *lexer) {
  while (true) {
    skip_blanks(lexer);

    if (lexer->eof(lexer)) {
      return -1;
    }

    int32_t column = (int32_t)lexer->get_column(lexer);

    if (!skip_comment(lexer)) {
      return column;
    }
  }
}

static bool end_of_line(Scanner *scanner, TSLexer *lexer, const bool *valid) {
  int32_t column = next_column(lexer);

  if (column > top(scanner) && valid[INDENT]) {
    array_push(&scanner->columns, (uint16_t)column);
    lexer->result_symbol = INDENT;

    return true;
  }

  if (column > top(scanner) && valid[CONTINUE]) {
    lexer->result_symbol = CONTINUE;

    return true;
  }

  if (!valid[NEWLINE]) {
    return false;
  }

  uint32_t open = scanner->columns.size;

  while (open > 0 && column < *array_get(&scanner->columns, open - 1)) {
    uint16_t outer = open > 1 ? *array_get(&scanner->columns, open - 2) : 0;

    // One that is between two blocks is of the inner one.
    if (column > outer) {
      *array_get(&scanner->columns, open - 1) = (uint16_t)column;
      break;
    }

    open--;
  }

  scanner->closed = (uint8_t)(scanner->columns.size - open);
  lexer->result_symbol = NEWLINE;

  return true;
}

bool tree_sitter_cabal_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  Scanner *scanner = payload;

  lexer->mark_end(lexer);

  bool is_other_line = skip_blanks(lexer);
  bool is_end = is_other_line || lexer->eof(lexer);

  if (!valid[RECOVERING] && is_end && (valid[NEWLINE] || valid[CONTINUE] || valid[INDENT])) {
    return end_of_line(scanner, lexer, valid);
  }

  bool is_of_block = lexer->lookahead == '-' && lexer->get_column(lexer) >= top(scanner);

  if (valid[DEDENT] && scanner->closed > 0 && !is_of_block) {
    scanner->closed--;
    array_pop(&scanner->columns);
    lexer->result_symbol = DEDENT;

    return true;
  }

  if (valid[COMMENT] && is_other_line && skip_comment(lexer)) {
    lexer->mark_end(lexer);
    lexer->result_symbol = COMMENT;

    return true;
  }

  return false;
}

unsigned tree_sitter_cabal_external_scanner_serialize(void *payload, char *buffer) {
  Scanner *scanner = payload;
  unsigned size = scanner->columns.size * sizeof(uint16_t);

  if (size + 1 > TREE_SITTER_SERIALIZATION_BUFFER_SIZE) {
    return 0;
  }

  buffer[0] = (char)scanner->closed;

  if (size > 0) {
    memcpy(buffer + 1, scanner->columns.contents, size);
  }

  return size + 1;
}

void tree_sitter_cabal_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
  Scanner *scanner = payload;

  scanner->closed = 0;
  array_clear(&scanner->columns);

  if (length > 1) {
    uint32_t count = (length - 1) / sizeof(uint16_t);

    array_reserve(&scanner->columns, count);
    memcpy(scanner->columns.contents, buffer + 1, count * sizeof(uint16_t));
    scanner->columns.size = count;
  }

  if (length > 0) {
    scanner->closed = (uint8_t)buffer[0];
  }
}

void *tree_sitter_cabal_external_scanner_create(void) { return ts_calloc(1, sizeof(Scanner)); }

void tree_sitter_cabal_external_scanner_destroy(void *payload) {
  Scanner *scanner = payload;

  array_delete(&scanner->columns);
  ts_free(scanner);
}
