#include "tree_sitter/parser.h"

#include <string.h>
#include <wctype.h>

enum Token { NEWLINE, BODY_NEWLINE, CONTRACT_NEWLINE, NOT_IN, NOT_IS, ATTRIBUTE_OPEN, FIELD_ATTRIBUTE_OPEN };

static void next(TSLexer *lexer) { lexer->advance(lexer, false); }

static void skip(TSLexer *lexer) { lexer->advance(lexer, true); }

static bool is_letter(int32_t c) { return iswalnum(c) || c == '_'; }

// Blanks, lines and comments. False when what comes is a `/` that divides.
static bool skip_blanks(TSLexer *lexer) {
  for (;;) {
    while (iswspace(lexer->lookahead)) {
      skip(lexer);
    }

    if (lexer->lookahead != '/') {
      return true;
    }

    next(lexer);

    if (lexer->lookahead == '/') {
      while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
        next(lexer);
      }
    } else if (lexer->lookahead == '*') {
      int32_t last = 0;

      next(lexer);

      while (!lexer->eof(lexer) && !(last == '*' && lexer->lookahead == '/')) {
        last = lexer->lookahead;
        next(lexer);
      }

      next(lexer);
    } else {
      return false;
    }
  }
}

static void read_word(TSLexer *lexer, char word[12]) {
  memset(word, 0, 12);

  for (unsigned length = 0; is_letter(lexer->lookahead); length++) {
    if (length < 11) {
      word[length] = (char)lexer->lookahead;
    }

    next(lexer);
  }
}

static bool is_contract(const char *word) {
  return strcmp(word, "requires") == 0 || strcmp(word, "ensures") == 0 || strcmp(word, "decreases") == 0 ||
         strcmp(word, "modifies") == 0;
}

static bool starts_word(TSLexer *lexer, const bool *valid) {
  char word[12];

  read_word(lexer, word);

  if (valid[CONTRACT_NEWLINE] && is_contract(word)) {
    lexer->result_symbol = CONTRACT_NEWLINE;
    return true;
  }

  if (strcmp(word, "else") == 0) {
    return false;
  }

  // `in` can also be the name of a field
  bool is_operator = strcmp(word, "as") == 0 || strcmp(word, "in") == 0 || strcmp(word, "is") == 0 || strcmp(word, "or") == 0;

  if (!is_operator || lexer->lookahead != ' ') {
    return true;
  }

  while (lexer->lookahead == ' ') {
    next(lexer);
  }

  return lexer->lookahead == '=';
}

// `!in` and `!is`, that aren't the start of a longer word: `!int`
static bool read_not(TSLexer *lexer, const bool *valid) {
  next(lexer);

  if (lexer->lookahead != 'i') {
    return false;
  }

  next(lexer);

  enum Token token = lexer->lookahead == 'n' ? NOT_IN : NOT_IS;

  if (!valid[token] || (lexer->lookahead != 'n' && lexer->lookahead != 's')) {
    return false;
  }

  next(lexer);

  if (is_letter(lexer->lookahead)) {
    return false;
  }

  lexer->mark_end(lexer);
  lexer->result_symbol = token;

  return true;
}

// `.a` goes on with the line before, and `.a: 1` is an element of a map
static bool starts_dot(TSLexer *lexer) {
  next(lexer);

  if (lexer->lookahead == '.' || iswdigit(lexer->lookahead)) {
    return true;
  }

  while (is_letter(lexer->lookahead)) {
    next(lexer);
  }

  return lexer->lookahead == ':';
}

// A line ends unless the next one starts with what can only go after a value
static bool starts_line(TSLexer *lexer, const bool *valid) {
  if (!skip_blanks(lexer) || lexer->eof(lexer)) {
    return false;
  }

  int32_t first = lexer->lookahead;

  if (is_letter(first)) {
    return starts_word(lexer, valid);
  }

  switch (first) {
    case ')':
    case ']':
    case '}':
    case ',':
    case ';':
    case ':':
    case '%':
    case '^':
    case '|':
    case '=':
    case '>':
      return false;
    case '.':
      return starts_dot(lexer);
    case '!':
      return read_not(lexer, valid) || lexer->lookahead != '=';
    case '{':
      lexer->result_symbol = valid[BODY_NEWLINE] ? BODY_NEWLINE : NEWLINE;
      return true;
  }

  next(lexer);

  switch (first) {
    case '+':
    case '-':
      return lexer->lookahead != ' ' && lexer->lookahead != '=';
    case '*':
      return lexer->lookahead != '*' && lexer->lookahead != '=';
    case '&':
      return lexer->lookahead != '&' && lexer->lookahead != '=';
    case '<':
      return lexer->lookahead == '-';
    case '$':
      return starts_word(lexer, valid);
  }

  return true;
}

static bool starts_declaration(TSLexer *lexer) {
  static const char *const WORDS[] = {"__global", "const", "enum", "fn", "interface", "module", "pub", "struct", "type", "union"};

  if (!skip_blanks(lexer)) {
    return false;
  }

  if (lexer->lookahead == '[' || lexer->lookahead == '@') {
    return true;
  }

  char word[12];

  read_word(lexer, word);

  for (unsigned i = 0; i < sizeof WORDS / sizeof *WORDS; i++) {
    if (strcmp(word, WORDS[i]) == 0) {
      return true;
    }
  }

  return false;
}

static bool read_attribute_open(TSLexer *lexer, const bool *valid, bool after_blank) {
  next(lexer);
  lexer->mark_end(lexer);

  if (!iswalpha(lexer->lookahead)) {
    return false;
  }

  // The `[` that is already read, and what goes in it
  unsigned depth = 1;

  while (depth > 0) {
    if (lexer->eof(lexer) || lexer->lookahead == '\n') {
      return false;
    }

    depth += lexer->lookahead == '[';
    depth -= lexer->lookahead == ']';
    next(lexer);
  }

  if (valid[FIELD_ATTRIBUTE_OPEN]) {
    while (lexer->lookahead == ' ' || lexer->lookahead == '\t' || lexer->lookahead == '\r') {
      next(lexer);
    }

    int32_t after = lexer->lookahead;

    lexer->result_symbol = FIELD_ATTRIBUTE_OPEN;
    return after_blank && (after == '\n' || after == '/' || after == '}');
  }

  lexer->result_symbol = ATTRIBUTE_OPEN;
  return starts_declaration(lexer);
}

void *tree_sitter_v_external_scanner_create(void) { return NULL; }

void tree_sitter_v_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_v_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_v_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}

bool tree_sitter_v_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  bool can_end = valid[NEWLINE] || valid[BODY_NEWLINE] || valid[CONTRACT_NEWLINE];
  bool after_blank = false;

  while (iswspace(lexer->lookahead) && !(can_end && lexer->lookahead == '\n')) {
    skip(lexer);
    after_blank = true;
  }

  if (lexer->lookahead == '[' && (valid[ATTRIBUTE_OPEN] || valid[FIELD_ATTRIBUTE_OPEN])) {
    return read_attribute_open(lexer, valid, after_blank);
  }

  if (lexer->lookahead == '!') {
    return read_not(lexer, valid);
  }

  if (!can_end || lexer->lookahead != '\n') {
    return false;
  }

  next(lexer);
  lexer->mark_end(lexer);
  lexer->result_symbol = NEWLINE;

  return starts_line(lexer, valid) && valid[lexer->result_symbol];
}
