#include "tree_sitter/alloc.h"
#include "tree_sitter/array.h"
#include "tree_sitter/parser.h"

#include <string.h>

enum TokenType { NEWLINE, INDENT, DEDENT, RECOVERY };

// The columns of the blocks that are open. The first one is the file.
typedef Array(uint16_t) Columns;

void *tree_sitter_firrtl_external_scanner_create(void) {
  Columns *columns = ts_calloc(1, sizeof(Columns));
  array_push(columns, 0);

  return columns;
}

void tree_sitter_firrtl_external_scanner_destroy(void *payload) {
  array_delete((Columns *)payload);
  ts_free(payload);
}

unsigned tree_sitter_firrtl_external_scanner_serialize(void *payload, char *buffer) {
  Columns *columns = payload;
  unsigned length = columns->size * sizeof(uint16_t);

  if (length > TREE_SITTER_SERIALIZATION_BUFFER_SIZE) {
    length = TREE_SITTER_SERIALIZATION_BUFFER_SIZE;
  }

  memcpy(buffer, columns->contents, length);

  return length;
}

void tree_sitter_firrtl_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
  Columns *columns = payload;
  array_clear(columns);

  if (length == 0) {
    array_push(columns, 0);
    return;
  }

  array_grow_by(columns, length / sizeof(uint16_t));
  memcpy(columns->contents, buffer, length);
}

static bool is_else(TSLexer *lexer) {
  const char *word = "else";

  for (int i = 0; i < 4; i++) {
    if (lexer->lookahead != word[i]) {
      return false;
    }

    lexer->advance(lexer, false);
  }

  return lexer->lookahead == ' ' || lexer->lookahead == ':' || lexer->lookahead == '\t';
}

// The three tokens are empty and go at the end of the line before.
bool tree_sitter_firrtl_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  Columns *columns = payload;

  if (valid[RECOVERY]) {
    return false;
  }

  lexer->mark_end(lexer);

  bool new_line = false;
  uint16_t column = 0;

  while (true) {
    if (lexer->lookahead == '\n') {
      new_line = true;
      column = 0;
      lexer->advance(lexer, true);
    } else if (lexer->lookahead == ' ' || lexer->lookahead == '\t') {
      column++;
      lexer->advance(lexer, true);
    } else if (lexer->lookahead == '\r' || lexer->lookahead == '\f') {
      lexer->advance(lexer, true);
    } else if (lexer->lookahead == ';') {
      while (lexer->lookahead != '\n' && !lexer->eof(lexer)) {
        lexer->advance(lexer, true);
      }
    } else {
      break;
    }
  }

  bool end = lexer->eof(lexer);

  if (end) {
    column = 0;
  }

  if (!new_line && !end) {
    return false;
  }

  uint16_t *current = array_back(columns);

  if (valid[INDENT] && column > *current) {
    array_push(columns, column);
    lexer->result_symbol = INDENT;
    return true;
  }

  // A line is of the block while it is further in than what the block is of.
  if (valid[DEDENT] && columns->size > 1 && (end || column <= *array_get(columns, columns->size - 2))) {
    array_pop(columns);
    lexer->result_symbol = DEDENT;
    return true;
  }

  if (valid[NEWLINE] && column <= *current && !end) {
    *current = column;

    if (is_else(lexer)) {
      return false;
    }

    lexer->result_symbol = NEWLINE;
    return true;
  }

  return false;
}
