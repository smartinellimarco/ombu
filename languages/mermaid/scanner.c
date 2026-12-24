#include <tree_sitter/array.h>
#include <tree_sitter/parser.h>

// The lines of a mind map and its kin are inside of the last one above that starts before them. What tells that takes
// nothing of the text: the line break after it is of the grammar.
enum { OPEN, NEXT, CLOSE, RECOVERY };

typedef Array(uint8_t) Columns;

#define MOST 255

static void advance(TSLexer *lexer) { lexer->advance(lexer, false); }

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r'; }

// `│   ├── a` is as deep as its name
static bool is_guide(int32_t c) { return c == 0x2502 || c == 0x251c || c == 0x2514 || c == 0x2500 || c == 0xa0; }

static void to_the_line_end(TSLexer *lexer) {
  while (lexer->lookahead != '\n' && !lexer->eof(lexer)) advance(lexer);
}

// `%% a`, and `%%{ … }%%`, that can be in many lines
static bool skip_comment(TSLexer *lexer) {
  if (lexer->lookahead != '%') return false;
  advance(lexer);
  if (lexer->lookahead != '%') return false;
  advance(lexer);

  bool is_directive = lexer->lookahead == '{';
  int32_t before = 0;

  while (is_directive && !(before == '}' && lexer->lookahead == '%') && !lexer->eof(lexer)) {
    before = lexer->lookahead;
    advance(lexer);
  }

  to_the_line_end(lexer);

  return true;
}

// The column where the next line with something starts, or -1 if there is none
static int next_column(TSLexer *lexer) {
  while (lexer->lookahead == '\n') {
    advance(lexer);

    int column = 0;

    while (is_blank(lexer->lookahead) || is_guide(lexer->lookahead)) {
      column += lexer->lookahead == '\t' ? 4 : 1;
      advance(lexer);
    }

    if (lexer->eof(lexer)) return -1;
    if (lexer->lookahead != '\n' && !skip_comment(lexer)) return column < MOST ? column : MOST;
  }

  return -1;
}

void *tree_sitter_mermaid_external_scanner_create(void) { return ts_calloc(1, sizeof(Columns)); }

void tree_sitter_mermaid_external_scanner_destroy(void *payload) {
  array_delete((Columns *)payload);
  ts_free(payload);
}

unsigned tree_sitter_mermaid_external_scanner_serialize(void *payload, char *buffer) {
  Columns *columns = payload;
  unsigned size = columns->size < TREE_SITTER_SERIALIZATION_BUFFER_SIZE ? columns->size : TREE_SITTER_SERIALIZATION_BUFFER_SIZE;

  if (size > 0) memcpy(buffer, columns->contents, size);

  return size;
}

void tree_sitter_mermaid_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
  Columns *columns = payload;

  array_clear(columns);
  for (unsigned i = 0; i < length; i++) array_push(columns, (uint8_t)buffer[i]);
}

bool tree_sitter_mermaid_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  Columns *columns = payload;

  if (valid[RECOVERY] || !(valid[OPEN] || valid[NEXT] || valid[CLOSE])) return false;

  lexer->mark_end(lexer);
  while (is_blank(lexer->lookahead)) advance(lexer);
  if (lexer->lookahead != '\n' && !lexer->eof(lexer)) return false;

  int column = next_column(lexer);
  int here = columns->size > 0 ? columns->contents[columns->size - 1] : -1;
  int around = columns->size > 1 ? columns->contents[columns->size - 2] : -1;

  if (valid[OPEN] && column > here) {
    array_push(columns, (uint8_t)column);
    lexer->result_symbol = OPEN;
    return true;
  }

  if (valid[NEXT] && column > around) {
    columns->contents[columns->size - 1] = (uint8_t)column;
    lexer->result_symbol = NEXT;
    return true;
  }

  if (valid[CLOSE] && columns->size > 0) {
    array_pop(columns);
    lexer->result_symbol = CLOSE;
    return true;
  }

  return false;
}
