#include "tree_sitter/alloc.h"
#include "tree_sitter/parser.h"
#include <string.h>

enum Token {
  NEWLINE,
  BLOCK_START,
  BODY_START,
  BLOCK_END,
  DEFINITION,
  FUNCTION,
  DOC_BLOCK,
  ELSE,
  IF,
  RECOVERING,
};

enum { MAX_DEPTH = 128, MAX_WORD = 12 };

typedef struct {
  uint16_t column;
  // It starts in a line of its own, and not after the `do` that opens it.
  bool on_new_line;
  // It is what a name is defined as.
  bool is_body;
} Block;

// The blocks that are open, the outermost first.
typedef struct {
  uint8_t depth;
  Block blocks[MAX_DEPTH];
} Scanner;

// The next code: where it is and how it starts.
typedef struct {
  bool on_new_line;
  bool at_end;
  bool after_comment;
  bool is_operator;
  uint16_t column;
  char start[MAX_WORD];
} Ahead;

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r' || c == '\n' || c == '\f'; }

static bool is_symbol(int32_t c) { return c > 0 && c < 128 && strchr("!$%^&*-=+<>.~\\/|:", c) != NULL; }

static bool is_word(int32_t c) {
  return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == '_' || c == '\'' ||
         c == '!' || c == '.' || c > 127;
}

static bool is(const char *start, const char *word) { return strcmp(start, word) == 0; }

static void next(TSLexer *lexer) { lexer->advance(lexer, false); }

static void rest_of_line(TSLexer *lexer) {
  while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
    next(lexer);
  }
}

// From after its opening, as `{- a {- b -} -}` and `{{ a {{ b }} }}`
static void nested(TSLexer *lexer, int32_t open, int32_t close) {
  int depth = 1;

  while (!lexer->eof(lexer) && depth > 0) {
    int32_t first = lexer->lookahead;

    next(lexer);

    if (first == '{' && lexer->lookahead == open) {
      next(lexer);
      depth++;
    } else if (first == close && lexer->lookahead == '}') {
      next(lexer);
      depth--;
    }
  }
}

// The first 11 signs of a token are kept, and all of it is gone over. It gives the last one.
static int32_t token(TSLexer *lexer, char *start) {
  int32_t first = lexer->lookahead;
  int32_t last;
  int length = 0;

  memset(start, 0, MAX_WORD);

  do {
    if (length < MAX_WORD - 1) {
      start[length++] = lexer->lookahead < 128 ? (char)lexer->lookahead : '_';
    }

    last = lexer->lookahead;
    next(lexer);
  } while (first == '{' ? length < 2 && (lexer->lookahead == '{' || lexer->lookahead == '-')
                        : (is_symbol(first) && is_symbol(lexer->lookahead)) ||
                              (is_word(first) && is_word(lexer->lookahead)));

  return last;
}

// `!x`, `-1` and `> watch` aren't operators.
static bool is_operator(int32_t after, const char *start) {
  return start[0] == '`' || (is_symbol(start[0]) && is_blank(after) && !is(start, "=") && !is(start, "|") &&
                             !is(start, "->") && !is(start, "!"));
}

static Block *top(Scanner *scanner) { return &scanner->blocks[scanner->depth - 1]; }

// A line at the column of the lines of a block is the next one of it, and what was to open has nothing.
static bool opens(Scanner *scanner, Ahead *ahead) {
  if (!ahead->on_new_line) {
    return true;
  }

  for (int i = 0; i < scanner->depth; i++) {
    if (scanner->blocks[i].on_new_line && ahead->column == scanner->blocks[i].column) {
      return false;
    }
  }

  return ahead->column > 0;
}

// What starts something is at its first sign, and what ends it is where the code before it does.
static bool starts(Scanner *scanner, const bool *valid, Ahead *ahead) {
  bool is_line = (valid[DEFINITION] || valid[FUNCTION]) && !(valid[NEWLINE] && ahead->on_new_line);
  bool is_block = (valid[BLOCK_START] || valid[BODY_START]) && opens(scanner, ahead);

  return is_line || is_block;
}

static Ahead look(Scanner *scanner, TSLexer *lexer, const bool *valid) {
  Ahead ahead = {0};

  for (;;) {
    while (is_blank(lexer->lookahead)) {
      ahead.on_new_line |= lexer->lookahead == '\n';
      lexer->advance(lexer, true);
    }

    if (lexer->eof(lexer)) {
      break;
    }

    ahead.column = (uint16_t)lexer->get_column(lexer);

    if (!ahead.after_comment && starts(scanner, valid, &ahead)) {
      lexer->mark_end(lexer);
    }

    int32_t last = token(lexer, ahead.start);

    if (is(ahead.start, "{-")) {
      nested(lexer, '-', '-');
    } else if (is(ahead.start, "---") && is_blank(lexer->lookahead)) {
      break;
    } else if (strncmp(ahead.start, "--", 2) == 0) {
      rest_of_line(lexer);
    } else {
      // `Nat.+` too
      ahead.is_operator =
          is_operator(lexer->lookahead, ahead.start) || (last == '.' && is_symbol(lexer->lookahead));

      return ahead;
    }

    ahead.after_comment = true;
  }

  // The text ends, or a `---` folds the rest of it
  ahead.on_new_line = ahead.at_end = true;

  return ahead;
}

// `a = b; c` in a block is two lines of it.
static bool closes(Scanner *scanner, const char *start) {
  return (start[0] != 0 && strchr(")]},", start[0]) != NULL) ||
         (start[0] == ';' && scanner->depth > 1 && top(scanner)->is_body) || is(start, "then") ||
         is(start, "else") || is(start, "with");
}

static bool is_keyword(const char *word) {
  static const char *const WORDS[] = {"ability", "cases", "do",   "else", "handle", "if",   "let",
                                      "match",   "structural", "then", "type", "unique", "use", "with"};

  for (int i = 0; i < 14; i++) {
    if (is(word, WORDS[i])) {
      return true;
    }
  }

  return false;
}

// What is after the names that start a line: `f a b = c` is a definition, and `a b -> c` a function.
static enum Token kind(TSLexer *lexer, char *start) {
  int depth = 0;
  bool are_names = true;

  // > a = b and test> a = b
  if (is_symbol(start[0]) || (is_word(start[0]) && lexer->lookahead == '>')) {
    return RECOVERING;
  }

  for (;;) {
    char first = start[0];

    if (depth == 0 && is(start, "=")) {
      return DEFINITION;
    }

    if (depth == 0 && is(start, "->")) {
      return are_names ? FUNCTION : RECOVERING;
    }

    if (first == '(' || first == '[' || first == '{') {
      depth++;
      are_names &= first == '(' && is_symbol(lexer->lookahead);
    } else if (first == ')' || first == ']' || first == '}') {
      depth--;
    } else if (first == '"') {
      while (!lexer->eof(lexer) && lexer->lookahead != '"') {
        next(lexer);
      }

      next(lexer);
    } else if (depth == 0) {
      are_names &= is_word(first);
    }

    if (depth < 0 || (depth == 0 && (first == ',' || first == ';' || is_keyword(start)))) {
      return RECOVERING;
    }

    bool is_new_line = false;

    while (is_blank(lexer->lookahead)) {
      is_new_line |= lexer->lookahead == '\n';
      next(lexer);
    }

    if (lexer->eof(lexer)) {
      return RECOVERING;
    }

    token(lexer, start);

    if (strncmp(start, "--", 2) == 0 || (is_new_line && !is(start, "="))) {
      return RECOVERING;
    }
  }
}

static bool found(TSLexer *lexer, enum Token token) {
  lexer->result_symbol = token;

  return true;
}

static bool scan(Scanner *scanner, TSLexer *lexer, const bool *valid) {
  lexer->mark_end(lexer);

  uint16_t column = scanner->depth > 0 ? top(scanner)->column : 0;
  Ahead ahead = look(scanner, lexer, valid);

  bool is_else = valid[ELSE] && is(ahead.start, "else");
  bool is_else_if = valid[IF] && !ahead.on_new_line && is(ahead.start, "if");

  if ((is_else || is_else_if) && !valid[RECOVERING]) {
    return false;
  }

  bool does_close = closes(scanner, ahead.start) && !valid[RECOVERING];
  bool goes_on = ahead.column > 0 && ahead.is_operator;

  if ((valid[BLOCK_START] || valid[BODY_START]) && !valid[RECOVERING] && !ahead.at_end && !does_close &&
      scanner->depth < MAX_DEPTH && opens(scanner, &ahead)) {
    if (ahead.after_comment) {
      return false;
    }

    scanner->blocks[scanner->depth++] = (Block){ahead.column, ahead.on_new_line, valid[BODY_START]};

    return found(lexer, valid[BODY_START] ? BODY_START : BLOCK_START);
  }

  if (valid[BLOCK_END] && scanner->depth > 0 &&
      (does_close || ahead.at_end || (ahead.on_new_line && ahead.column < column && !goes_on))) {
    scanner->depth--;

    return found(lexer, BLOCK_END);
  }

  if (valid[NEWLINE] && ahead.on_new_line && !ahead.at_end && ahead.column == column && !does_close && !goes_on) {
    return found(lexer, NEWLINE);
  }

  if (valid[DOC_BLOCK] && is(ahead.start, "{{") && !ahead.after_comment) {
    nested(lexer, '{', '}');
    lexer->mark_end(lexer);

    return found(lexer, DOC_BLOCK);
  }

  if ((valid[DEFINITION] || valid[FUNCTION]) && !valid[RECOVERING] && !ahead.after_comment && !ahead.at_end) {
    enum Token is = kind(lexer, ahead.start);

    return is != RECOVERING && valid[is] && found(lexer, is);
  }

  return false;
}

void *tree_sitter_unison_external_scanner_create(void) { return ts_calloc(1, sizeof(Scanner)); }

void tree_sitter_unison_external_scanner_destroy(void *payload) { ts_free(payload); }

unsigned tree_sitter_unison_external_scanner_serialize(void *payload, char *buffer) {
  Scanner *scanner = payload;
  unsigned size = scanner->depth * sizeof(Block);

  memcpy(buffer, scanner->blocks, size);

  return size;
}

void tree_sitter_unison_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
  Scanner *scanner = payload;

  scanner->depth = (uint8_t)(length / sizeof(Block));

  if (length > 0) {
    memcpy(scanner->blocks, buffer, length);
  }
}

bool tree_sitter_unison_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  return scan(payload, lexer, valid);
}
