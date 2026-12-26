#include "tree_sitter/alloc.h"
#include "tree_sitter/array.h"
#include "tree_sitter/parser.h"

#include <string.h>

enum Token { OPEN, OPEN_LET, OPEN_BELOW, NEXT, CLOSE, OPEN_IDIOM, RECOVERING };

// `is_open` is a block that starts in the line of its keyword: until it has a second line, the blocks inside of it can
// start before its column
//
//   private instance
//     a = b
typedef struct {
  uint16_t column;
  bool is_open;
  bool is_let;
} Block;

typedef Array(Block) Blocks;

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r' || c == '\f' || c == 0xa0; }

static void skip_line(TSLexer *lexer) {
  while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
    lexer->advance(lexer, false);
  }
}

// {- a {- b -} c -}, from its first `-`
static void skip_block(TSLexer *lexer) {
  unsigned depth = 1;

  lexer->advance(lexer, false);

  while (!lexer->eof(lexer) && depth > 0) {
    int32_t before = lexer->lookahead;

    lexer->advance(lexer, false);

    if (before == '{' && lexer->lookahead == '-') {
      depth++;
      lexer->advance(lexer, false);
    } else if (before == '-' && lexer->lookahead == '}') {
      depth--;
      lexer->advance(lexer, false);
    }
  }
}

static bool is_name(int32_t c) { return c > ' ' && strchr(".;{}()@\"", c < 128 ? (char)c : 'a') == NULL; }

static bool is_in_let(Blocks *blocks) {
  for (unsigned i = 0; i < blocks->size; i++) {
    if (blocks->contents[i].is_let) {
      return true;
    }
  }

  return false;
}

static bool scan_word(TSLexer *lexer, const char *word) {
  for (; *word != 0 && lexer->lookahead == *word; word++) {
    lexer->advance(lexer, false);
  }

  return *word == 0 && !is_name(lexer->lookahead);
}

// What ends a block before its line does: `(let a = b)` and `let a = b in c`, that isn't the one of `with a in b`. A
// `where` in the column of a block is of what the block is in:
//
//   a = do
//     b
//     where
static bool is_end(TSLexer *lexer, Blocks *blocks, bool is_in_column) {
  switch (lexer->lookahead) {
  case ')':
  case '}':
  case 0x2984: // ⦄
  case 0x2988: // ⦈
    return true;

  case '|':
    lexer->advance(lexer, false);

    return lexer->lookahead == ')';

  case 'i':
    return scan_word(lexer, "in") && is_in_let(blocks);

  case 'w':
    return is_in_column && scan_word(lexer, "where");

  default:
    return false;
  }
}

static uint16_t closed_column(Blocks *blocks) {
  for (unsigned i = blocks->size; i > 0; i--) {
    if (!blocks->contents[i - 1].is_open) {
      return blocks->contents[i - 1].column;
    }
  }

  return 0;
}

static void open_block(Blocks *blocks, uint16_t column, bool has_line, bool is_let) {
  for (unsigned i = blocks->size; i > 0 && blocks->contents[i - 1].column >= column; i--) {
    blocks->contents[i - 1].column = column;
  }

  Block block = {column, !has_line, is_let};

  array_push(blocks, block);
}

// (| a |), and `(|a| + b)` has a name
static bool scan_idiom(TSLexer *lexer) {
  while (lexer->lookahead == '\n' || is_blank(lexer->lookahead)) {
    lexer->advance(lexer, true);
  }

  if (lexer->lookahead != '(') {
    return false;
  }

  lexer->advance(lexer, false);

  if (lexer->lookahead != '|') {
    return false;
  }

  lexer->advance(lexer, false);
  lexer->mark_end(lexer);
  lexer->result_symbol = OPEN_IDIOM;

  return lexer->lookahead == '\n' || is_blank(lexer->lookahead);
}

// The layout of Haskell: a block is of the column of its first token
bool tree_sitter_agda_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  Blocks *blocks = payload;

  if (valid[RECOVERING]) {
    return false;
  }

  if (!(valid[OPEN] || valid[OPEN_LET] || valid[OPEN_BELOW] || valid[NEXT] || valid[CLOSE])) {
    return valid[OPEN_IDIOM] && scan_idiom(lexer);
  }

  bool has_line = false;
  uint16_t column = 0;

  lexer->mark_end(lexer);

  while (!lexer->eof(lexer)) {
    int32_t c = lexer->lookahead;

    if (c == '\n' || is_blank(c)) {
      has_line = has_line || c == '\n';
      lexer->advance(lexer, false);
      continue;
    }

    column = (uint16_t)lexer->get_column(lexer);

    if (c != '-' && c != '{') {
      break;
    }

    lexer->advance(lexer, false);

    if (lexer->lookahead != '-') {
      break;
    }

    if (c == '-') {
      skip_line(lexer);
    } else {
      skip_block(lexer);
    }
  }

  if (lexer->eof(lexer)) {
    lexer->result_symbol = CLOSE;

    if (!valid[CLOSE] || blocks->size == 0) {
      return false;
    }

    array_pop(blocks);

    return true;
  }

  uint16_t around = blocks->size > 0 ? array_back(blocks)->column : 0;
  bool ends = is_end(lexer, blocks, has_line && column == around);
  bool opens = valid[OPEN] || valid[OPEN_LET] || (valid[OPEN_BELOW] && has_line);

  if (opens && !ends && (blocks->size == 0 || column > (has_line ? closed_column(blocks) : around))) {
    open_block(blocks, column, has_line, valid[OPEN_LET]);
    lexer->result_symbol = valid[OPEN_LET] ? OPEN_LET : valid[OPEN_BELOW] ? OPEN_BELOW : OPEN;

    return true;
  }

  if (valid[CLOSE] && blocks->size > 1 && (ends || (has_line && column < around))) {
    array_pop(blocks);
    lexer->result_symbol = CLOSE;

    return true;
  }

  if (valid[NEXT] && !ends && has_line && (column == around || (blocks->size < 2 && column < around))) {
    if (blocks->size > 0) {
      array_back(blocks)->is_open = false;
    }

    lexer->result_symbol = NEXT;

    return true;
  }

  return false;
}

void *tree_sitter_agda_external_scanner_create(void) { return ts_calloc(1, sizeof(Blocks)); }

void tree_sitter_agda_external_scanner_destroy(void *payload) {
  array_delete((Blocks *)payload);
  ts_free(payload);
}

unsigned tree_sitter_agda_external_scanner_serialize(void *payload, char *buffer) {
  Blocks *blocks = payload;
  unsigned size = blocks->size * sizeof(Block);

  if (size == 0 || size > TREE_SITTER_SERIALIZATION_BUFFER_SIZE) {
    return 0;
  }

  memcpy(buffer, blocks->contents, size);

  return size;
}

void tree_sitter_agda_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
  Blocks *blocks = payload;

  array_clear(blocks);

  if (length > 0) {
    array_reserve(blocks, length / sizeof(Block));
    memcpy(blocks->contents, buffer, length);
    blocks->size = length / sizeof(Block);
  }
}
