#include "tree_sitter/alloc.h"
#include "tree_sitter/parser.h"
#include <stddef.h>
#include <string.h>

enum Token {
  NEWLINE,
  IN_A_TYPE,
  PREPROC_ARG,
  END_OF_DIRECTIVE,
  END_OF_IF,
  END_OF_ENDIF,
  PREPROC_BRANCHES,
  OPEN_PARAMETERS,
  START_OF_TEXT,
  TEXT,
  END_OF_TEXT,
  IN_A_STRING,
};

enum { MAX_DEPTH = 64, MAX_WORD = 8 };

typedef struct {
  // How many opened the text we are in
  uint8_t quotes;
  // The conditionals that are open, and of each if its first branch opens what it doesn't close
  uint8_t depth;
  bool is_cut[MAX_DEPTH];
} Scanner;

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r' || c == '\f' || c == '\v'; }

static bool is_in_word(int32_t c) {
  return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == '_' || c == '@';
}

static void next(TSLexer *lexer) { lexer->advance(lexer, false); }

static bool found(TSLexer *lexer, enum Token token) {
  lexer->result_symbol = token;

  return true;
}

static void skip_comment(TSLexer *lexer) {
  int32_t last = 0;

  next(lexer);

  while (!lexer->eof(lexer) && !(last == '*' && lexer->lookahead == '/')) {
    last = lexer->lookahead;
    next(lexer);
  }

  next(lexer);
}

static void read_word(TSLexer *lexer, char *word) {
  int length = 0;

  memset(word, 0, MAX_WORD);

  while (is_in_word(lexer->lookahead)) {
    if (length < MAX_WORD - 1) {
      word[length++] = (char)lexer->lookahead;
    }

    next(lexer);
  }
}

// The ones that start a statement and have parentheses after them
static bool is_keyword(const char *word) {
  static const char *const WORDS[] = {"assert", "for", "if", "return", "switch", "while"};

  for (int i = 0; i < 6; i++) {
    if (strcmp(word, WORDS[i]) == 0) {
      return true;
    }
  }

  return false;
}

// Up to the next code: is there a line break before it?
static bool skip_blanks(TSLexer *lexer, bool *is_divided) {
  bool has_line = false;

  for (;;) {
    while (is_blank(lexer->lookahead) || lexer->lookahead == '\n') {
      has_line |= lexer->lookahead == '\n';
      next(lexer);
    }

    if (lexer->lookahead != '/') {
      return has_line;
    }

    next(lexer);

    if (lexer->lookahead == '/') {
      while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
        next(lexer);
      }
    } else if (lexer->lookahead == '*') {
      skip_comment(lexer);
    } else {
      *is_divided = true;

      return has_line;
    }
  }
}

// The end of a line ends a statement, unless the next one starts with what only goes on
static bool scan_newline(TSLexer *lexer, bool is_type) {
  bool is_divided = false;

  lexer->mark_end(lexer);
  lexer->result_symbol = NEWLINE;

  bool has_line = skip_blanks(lexer, &is_divided);
  int32_t first = lexer->lookahead;

  if (lexer->eof(lexer) || first == '}') {
    return true;
  }

  if (!has_line || is_divided) {
    return false;
  }

  switch (first) {
    case ',':
    case '.':
    case ':':
    case ';':
    case '*':
    case '%':
    case '>':
    case '<':
    case '=':
    case '[':
    case '(':
    case ')':
    case '?':
    case '^':
    case '|':
    case '&':
      return false;
    case '+':
    case '-':
      next(lexer);
      return lexer->lookahead == first;
    case '!':
      next(lexer);
      return lexer->lookahead != '=';
    default:
      break;
  }

  if (!is_type || !is_in_word(first)) {
    return true;
  }

  // The names of `int` over `a, b;`, but not `new a` over `while (b)`
  char word[MAX_WORD];

  read_word(lexer, word);

  if (is_keyword(word)) {
    return true;
  }

  skip_blanks(lexer, &is_divided);

  int32_t last = lexer->lookahead;

  return last != ',' && last != ';' && last != '[' && last != '=' && last != '(';
}

// Over a quote
static void skip_string(TSLexer *lexer) {
  int32_t quote = lexer->lookahead;

  next(lexer);

  while (!lexer->eof(lexer) && lexer->lookahead != quote && lexer->lookahead != '\n') {
    if (lexer->lookahead == '\\') {
      next(lexer);
    }

    next(lexer);
  }

  if (lexer->lookahead == quote) {
    next(lexer);
  }
}

// Up to the next directive, at its `#`: is all that opens closed?
static bool skip_code(TSLexer *lexer) {
  int depth = 0;
  bool is_balanced = true;
  bool starts_line = true;

  while (!lexer->eof(lexer) && !(starts_line && lexer->lookahead == '#')) {
    int32_t c = lexer->lookahead;

    starts_line = c == '\n' || (starts_line && is_blank(c));

    if (c == '"' || c == '\'') {
      skip_string(lexer);
      continue;
    }

    next(lexer);

    if (c == '/' && lexer->lookahead == '/') {
      while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
        next(lexer);
      }
    } else if (c == '/' && lexer->lookahead == '*') {
      skip_comment(lexer);
    } else if (c == '(' || c == '[' || c == '{') {
      depth++;
    } else if (c == ')' || c == ']' || c == '}') {
      depth--;
      is_balanced &= depth >= 0;
    }
  }

  return is_balanced && depth == 0;
}

// Over the `#` of a directive
static void read_directive(TSLexer *lexer, char *word) {
  next(lexer);

  while (is_blank(lexer->lookahead)) {
    next(lexer);
  }

  read_word(lexer, word);
}

// From after an `#if`: does its first branch open what it doesn't close?
static bool is_cut(TSLexer *lexer) {
  char word[MAX_WORD];
  int depth = 0;

  // One inside is there whole, or has its own cuts
  for (;;) {
    bool is_balanced = skip_code(lexer);

    if (lexer->eof(lexer)) {
      return false;
    }

    if (depth == 0 && !is_balanced) {
      return true;
    }

    read_directive(lexer, word);

    if (strcmp(word, "if") == 0) {
      depth++;
    } else if (strcmp(word, "endif") == 0) {
      if (depth == 0) {
        return false;
      }

      depth--;
    } else if (depth == 0 && (strcmp(word, "else") == 0 || strcmp(word, "elseif") == 0)) {
      return false;
    }
  }
}

// Up to the `#endif` of the conditional we are in
static bool scan_branches(TSLexer *lexer) {
  char word[MAX_WORD];
  int depth = 0;

  while (!lexer->eof(lexer)) {
    skip_code(lexer);
    lexer->mark_end(lexer);

    if (lexer->eof(lexer)) {
      break;
    }

    read_directive(lexer, word);

    if (strcmp(word, "if") == 0) {
      depth++;
    } else if (strcmp(word, "endif") == 0 && depth-- == 0) {
      break;
    }
  }

  return found(lexer, PREPROC_BRANCHES);
}

// The text after a directive, with no blanks nor comments around it. A `\` goes on in the next line.
static bool scan_directive(Scanner *scanner, TSLexer *lexer, const bool *valid) {
  bool has_text = false;

  lexer->mark_end(lexer);

  while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
    if (is_blank(lexer->lookahead)) {
      next(lexer);
    } else if (lexer->lookahead == '\\') {
      next(lexer);

      if (lexer->lookahead == '\r') {
        next(lexer);
      }

      if (lexer->lookahead == '\n') {
        next(lexer);
      } else {
        lexer->mark_end(lexer);
        has_text = true;
      }
    } else if (lexer->lookahead == '/') {
      next(lexer);

      if (lexer->lookahead == '/') {
        break;
      }

      if (lexer->lookahead != '*') {
        lexer->mark_end(lexer);
        has_text = true;
        continue;
      }

      // Only one that ends in this line can be in the middle of the text
      if (!has_text) {
        return false;
      }

      int32_t last = 0;

      next(lexer);

      while (!lexer->eof(lexer) && lexer->lookahead != '\n' && !(last == '*' && lexer->lookahead == '/')) {
        last = lexer->lookahead;
        next(lexer);
      }

      if (lexer->lookahead == '/') {
        next(lexer);
      }
    } else {
      if (!valid[PREPROC_ARG]) {
        return false;
      }

      if (lexer->lookahead == '"' || lexer->lookahead == '\'') {
        skip_string(lexer);
      } else {
        next(lexer);
      }

      lexer->mark_end(lexer);
      has_text = true;
    }
  }

  if (has_text) {
    return found(lexer, PREPROC_ARG);
  }

  // Over a `//`, which goes before the end
  if (lexer->lookahead == '/') {
    return false;
  }

  if (!lexer->eof(lexer)) {
    next(lexer);
  }

  lexer->mark_end(lexer);

  if (valid[END_OF_IF]) {
    if (scanner->depth < MAX_DEPTH) {
      scanner->is_cut[scanner->depth++] = is_cut(lexer);
    }

    return found(lexer, END_OF_IF);
  }

  if (valid[END_OF_ENDIF]) {
    scanner->depth -= scanner->depth > 0;

    return found(lexer, END_OF_ENDIF);
  }

  if (valid[PREPROC_BRANCHES] && scanner->depth > 0 && scanner->is_cut[scanner->depth - 1]) {
    return scan_branches(lexer);
  }

  return found(lexer, END_OF_DIRECTIVE);
}

// `"""`, or more of them
static bool scan_start(Scanner *scanner, TSLexer *lexer) {
  uint8_t quotes = 0;

  while (is_blank(lexer->lookahead) || lexer->lookahead == '\n') {
    lexer->advance(lexer, true);
  }

  while (lexer->lookahead == '"' && quotes < 255) {
    next(lexer);
    quotes++;
  }

  if (quotes < 3) {
    return false;
  }

  scanner->quotes = quotes;
  lexer->mark_end(lexer);

  return found(lexer, START_OF_TEXT);
}

static bool scan_text(Scanner *scanner, TSLexer *lexer) {
  bool has_text = false;

  while (!lexer->eof(lexer) && lexer->lookahead != '\\') {
    uint8_t quotes = 0;

    lexer->mark_end(lexer);

    while (lexer->lookahead == '"' && quotes < scanner->quotes) {
      next(lexer);
      quotes++;
    }

    if (quotes == scanner->quotes) {
      if (!has_text) {
        scanner->quotes = 0;
        lexer->mark_end(lexer);
      }

      return found(lexer, has_text ? TEXT : END_OF_TEXT);
    }

    if (quotes == 0) {
      next(lexer);
    }

    has_text = true;
  }

  lexer->mark_end(lexer);

  return has_text && found(lexer, TEXT);
}

void *tree_sitter_sourcepawn_external_scanner_create(void) { return ts_calloc(1, sizeof(Scanner)); }

void tree_sitter_sourcepawn_external_scanner_destroy(void *payload) { ts_free(payload); }

unsigned tree_sitter_sourcepawn_external_scanner_serialize(void *payload, char *buffer) {
  Scanner *scanner = payload;
  unsigned size = offsetof(Scanner, is_cut) + scanner->depth;

  memcpy(buffer, scanner, size);

  return size;
}

void tree_sitter_sourcepawn_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
  memset(payload, 0, sizeof(Scanner));

  if (length > 0) {
    memcpy(payload, buffer, length);
  }
}

bool tree_sitter_sourcepawn_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  // Where all of them can go something isn't read
  if (valid[IN_A_STRING]) {
    return false;
  }

  if (valid[TEXT]) {
    return scan_text(payload, lexer);
  }

  if (valid[OPEN_PARAMETERS] && lexer->lookahead == '(') {
    next(lexer);
    lexer->mark_end(lexer);

    return found(lexer, OPEN_PARAMETERS);
  }

  if (valid[END_OF_DIRECTIVE] || valid[END_OF_IF] || valid[END_OF_ENDIF]) {
    return scan_directive(payload, lexer, valid);
  }

  if (valid[NEWLINE] && scan_newline(lexer, valid[IN_A_TYPE])) {
    return true;
  }

  return valid[START_OF_TEXT] && scan_start(payload, lexer);
}
