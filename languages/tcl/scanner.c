#include "tree_sitter/alloc.h"
#include "tree_sitter/parser.h"

#include <string.h>
#include <wctype.h>

enum Token {
  COMMENT,
  UNPACK,
  SCRIPT_OPEN,
  SCRIPT_CLOSE,
  LIST_OPEN,
  TEXT_OPEN,
  EXPR_OPEN,
  VARIABLE_OPEN,
  WORD_OPEN,
  WORD_CLOSE,
  WORD_BRACKET,
  LONE_BRACKET,
  NEWLINE,
  BRACKET_CLOSE,
  RECOVERING,
};

// Every script in braces that is open, with the braces that are open in it without being of a word or a
// script: the ones of its comments and the ones in the middle of a word, which Tcl counts too.
typedef struct {
  uint8_t loose[TREE_SITTER_SERIALIZATION_BUFFER_SIZE];
  unsigned count;
} Scanner;

static void next(TSLexer *lexer) {
  lexer->advance(lexer, false);
}

static bool is_space(int32_t character) {
  return character == ' ' || character == '\t' || character == '\r' || character == '\f';
}

// Up to what comes next: a line that ends in `\` goes on in the next one. False when that `\` is of a word.
static bool skip_blanks(TSLexer *lexer, bool stops_at_newline) {
  while (is_space(lexer->lookahead) || lexer->lookahead == '\\' || (lexer->lookahead == '\n' && !stops_at_newline)) {
    bool continues = lexer->lookahead == '\\';

    lexer->advance(lexer, true);

    if (continues && lexer->lookahead == '\r') {
      lexer->advance(lexer, true);
    }

    if (continues && lexer->lookahead != '\n') {
      return false;
    }

    if (continues) {
      lexer->advance(lexer, true);
    }
  }

  return true;
}

static bool scan_comment(Scanner *scanner, TSLexer *lexer) {
  uint8_t *loose = scanner->count > 0 ? &scanner->loose[scanner->count - 1] : NULL;

  while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
    if (loose && lexer->lookahead == '}' && *loose == 0) {
      break;
    }

    if (loose && lexer->lookahead == '}') {
      (*loose)--;
    }

    if (loose && lexer->lookahead == '{') {
      (*loose)++;
    }

    if (lexer->lookahead == '\\') {
      next(lexer);
    }

    if (lexer->lookahead == '\r') {
      next(lexer);
      continue;
    }

    if (!lexer->eof(lexer)) {
      next(lexer);
    }
  }

  lexer->mark_end(lexer);
  lexer->result_symbol = COMMENT;

  return true;
}

// What a word in braces looks like.
typedef struct {
  bool has_lines;
  bool has_command;
  bool is_balanced;
  bool is_last;
  bool is_c;
} Shape;

static Shape shape_of(TSLexer *lexer) {
  Shape shape = {false, false, true, false, false};
  unsigned open = 1;
  int brackets = 0;

  while (is_space(lexer->lookahead)) {
    next(lexer);
  }

  int32_t first = lexer->lookahead;
  bool is_name = iswalpha(first) || first == '_' || first == ':' || first == '$' || first == '[';

  while (iswspace(lexer->lookahead)) {
    shape.has_lines = shape.has_lines || lexer->lookahead == '\n';
    next(lexer);
  }

  // `if (a)` and `while (a)`, as the conditions of Tcl are in braces, and the `@A = b` of critcl
  char word[6] = {0};

  shape.is_c = lexer->lookahead == '@';

  for (unsigned length = 0; iswalpha(lexer->lookahead) && length < 5; length++) {
    word[length] = (char)lexer->lookahead;
    next(lexer);
  }

  while (is_space(lexer->lookahead)) {
    shape.has_command = is_name;
    next(lexer);
  }

  shape.is_c = shape.is_c || (lexer->lookahead == '(' && (strcmp(word, "if") == 0 || strcmp(word, "while") == 0));

  while (!lexer->eof(lexer) && open > 0) {
    shape.has_lines = shape.has_lines || lexer->lookahead == '\n';
    shape.has_command = shape.has_command || (is_name && lexer->lookahead == ' ');

    if (lexer->lookahead == '{') {
      open++;
    }

    if (lexer->lookahead == '}') {
      open--;
    }

    if (lexer->lookahead == '[') {
      brackets++;
    }

    if (lexer->lookahead == ']') {
      brackets--;
    }

    if (lexer->lookahead == '\\') {
      next(lexer);
    }

    next(lexer);
  }

  shape.is_balanced = brackets == 0;

  while (is_space(lexer->lookahead)) {
    next(lexer);
  }

  int32_t after = lexer->lookahead;

  shape.is_last = lexer->eof(lexer) || after == '\n' || after == ';' || after == ']' || after == '}';

  return shape;
}

static bool scan_open(Scanner *scanner, TSLexer *lexer, const bool *valid) {
  next(lexer);
  lexer->mark_end(lexer);

  if (valid[UNPACK] && lexer->lookahead == '*') {
    next(lexer);

    if (lexer->lookahead == '}') {
      next(lexer);

      if (!lexer->eof(lexer) && !iswspace(lexer->lookahead) && lexer->lookahead != ']' && lexer->lookahead != '}') {
        lexer->mark_end(lexer);
        lexer->result_symbol = UNPACK;

        return true;
      }
    }

    lexer->result_symbol = TEXT_OPEN;

    return valid[TEXT_OPEN];
  }

  if (valid[EXPR_OPEN]) {
    lexer->result_symbol = EXPR_OPEN;

    return true;
  }

  bool is_script = valid[SCRIPT_OPEN];
  bool is_list = valid[LIST_OPEN];

  // foreach {a b} $list { … }
  if (is_script && is_list) {
    is_script = shape_of(lexer).is_last;
  }

  // switch $value { … }, and switch $value {pattern} { … }
  if (is_list && valid[TEXT_OPEN]) {
    is_list = shape_of(lexer).is_last;
  }

  // Of a command whose words can be anything.
  if (is_script && valid[TEXT_OPEN]) {
    Shape shape = shape_of(lexer);

    is_script =
        !shape.is_c && (shape.has_lines || (shape.has_command && shape.is_balanced && shape.is_last));
  }

  if (is_script && scanner->count < sizeof(scanner->loose)) {
    scanner->loose[scanner->count++] = 0;
    lexer->result_symbol = SCRIPT_OPEN;

    return true;
  }

  lexer->result_symbol = is_list ? LIST_OPEN : TEXT_OPEN;

  return is_list || valid[TEXT_OPEN];
}

bool tree_sitter_tcl_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  Scanner *scanner = payload;
  uint8_t *loose = scanner->count > 0 ? &scanner->loose[scanner->count - 1] : NULL;

  if (valid[RECOVERING]) {
    return false;
  }

  if (valid[VARIABLE_OPEN] && lexer->lookahead == '{') {
    next(lexer);
    lexer->result_symbol = VARIABLE_OPEN;

    return true;
  }

  if (valid[WORD_OPEN] && lexer->lookahead == '{') {
    next(lexer);

    if (loose) {
      (*loose)++;
    }

    lexer->result_symbol = WORD_OPEN;

    return true;
  }

  if (valid[WORD_CLOSE] && lexer->lookahead == '}' && (!loose || *loose > 0)) {
    next(lexer);

    if (loose) {
      (*loose)--;
    }

    lexer->result_symbol = WORD_CLOSE;

    return true;
  }

  if (valid[WORD_BRACKET] && !valid[BRACKET_CLOSE] && lexer->lookahead == ']') {
    next(lexer);
    lexer->result_symbol = WORD_BRACKET;

    return true;
  }

  if (!skip_blanks(lexer, valid[NEWLINE])) {
    return false;
  }

  if (valid[LONE_BRACKET] && !valid[BRACKET_CLOSE] && lexer->lookahead == ']') {
    next(lexer);
    lexer->result_symbol = LONE_BRACKET;

    return true;
  }

  if (valid[COMMENT] && lexer->lookahead == '#') {
    return scan_comment(scanner, lexer);
  }

  if (valid[SCRIPT_CLOSE] && lexer->lookahead == '}') {
    next(lexer);
    scanner->count--;
    lexer->result_symbol = SCRIPT_CLOSE;

    return true;
  }

  bool opens = valid[SCRIPT_OPEN] || valid[LIST_OPEN] || valid[TEXT_OPEN] || valid[EXPR_OPEN] || valid[UNPACK];

  return opens && lexer->lookahead == '{' && scan_open(scanner, lexer, valid);
}

void *tree_sitter_tcl_external_scanner_create(void) {
  return ts_calloc(1, sizeof(Scanner));
}

void tree_sitter_tcl_external_scanner_destroy(void *payload) {
  ts_free(payload);
}

unsigned tree_sitter_tcl_external_scanner_serialize(void *payload, char *buffer) {
  Scanner *scanner = payload;

  for (unsigned i = 0; i < scanner->count; i++) {
    buffer[i] = scanner->loose[i];
  }

  return scanner->count;
}

void tree_sitter_tcl_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
  Scanner *scanner = payload;

  scanner->count = length;

  for (unsigned i = 0; i < length; i++) {
    scanner->loose[i] = buffer[i];
  }
}
