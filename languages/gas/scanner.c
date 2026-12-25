#include "tree_sitter/parser.h"
#include <string.h>

// `#`, `@` and `;` start a comment in some processors, and in others they are a number, the type of a
// symbol and the end of a statement. Nothing says which processor a file is for, but how they are
// written does.
enum Token { COMMENT, BLOCK_COMMENT, HASH, LINE_START, STRING_TEXT };

static const char *const DIRECTIVES[] = {"define", "elif", "else",    "endif",  "error", "if",     "ifdef",
                                         "ifndef", "include", "line", "pragma", "undef", "warning"};
static const char *const TYPES[] = {"common",     "fini_array", "function",  "gnu_indirect_function",
                                    "init_array", "nobits",     "note",      "notype",
                                    "object",     "preinit_array", "progbits", "tls_object", "unwind"};

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r' || c == '\f'; }

static bool is_letter(int32_t c) { return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c == '_'; }

static bool is_digit(int32_t c) { return c >= '0' && c <= '9'; }

static bool is_end(TSLexer *lexer) { return lexer->eof(lexer) || lexer->lookahead == '\n'; }

static void next(TSLexer *lexer) { lexer->advance(lexer, false); }

// The word that is next, or as much of it as any word of ours has.
static void read_word(TSLexer *lexer, char word[32]) {
  unsigned size = 0;

  while (is_letter(lexer->lookahead) || is_digit(lexer->lookahead)) {
    if (size < 31) {
      word[size++] = (char)lexer->lookahead;
    }

    next(lexer);
  }

  word[size] = 0;
}

static bool is_one_of(const char *word, const char *const *words, unsigned count) {
  for (unsigned i = 0; i < count; i++) {
    if (strcmp(word, words[i]) == 0) {
      return true;
    }
  }

  return false;
}

static bool comment(TSLexer *lexer) {
  while (!is_end(lexer)) {
    next(lexer);
  }

  lexer->mark_end(lexer);
  lexer->result_symbol = COMMENT;

  return true;
}

static bool block_comment(TSLexer *lexer) {
  int32_t last = 0;

  while (!lexer->eof(lexer) && !(last == '*' && lexer->lookahead == '/')) {
    last = lexer->lookahead;
    next(lexer);
  }

  next(lexer);
  lexer->mark_end(lexer);
  lexer->result_symbol = BLOCK_COMMENT;

  return true;
}

// `#1` and `#SIZE` are numbers, and `# one` and `#one more` comments.
static bool hash(TSLexer *lexer, const bool *valid) {
  char word[32];

  next(lexer);
  lexer->mark_end(lexer);

  bool is_glued = !is_blank(lexer->lookahead) && lexer->lookahead != '#' && !is_end(lexer);

  if (valid[LINE_START]) {
    while (is_blank(lexer->lookahead)) {
      next(lexer);
    }

    read_word(lexer, word);

    if (is_one_of(word, DIRECTIVES, sizeof DIRECTIVES / sizeof *DIRECTIVES)) {
      return false;
    }

    return comment(lexer);
  }

  if (is_glued && valid[HASH]) {
    bool is_word = is_letter(lexer->lookahead);

    read_word(lexer, word);

    while (is_word && is_blank(lexer->lookahead)) {
      next(lexer);
    }

    if (!is_word || !(is_letter(lexer->lookahead) || lexer->lookahead == '\'')) {
      lexer->result_symbol = HASH;

      return true;
    }
  }

  return comment(lexer);
}

// `name@PLT` and `@function` are of a symbol, and `add r0, r1 @ one` has a comment.
static bool at(TSLexer *lexer, const bool *valid, bool is_apart) {
  char word[32];

  next(lexer);

  if (valid[LINE_START] || !is_letter(lexer->lookahead)) {
    return comment(lexer);
  }

  read_word(lexer, word);

  if (!is_apart || is_one_of(word, TYPES, sizeof TYPES / sizeof *TYPES)) {
    return false;
  }

  return comment(lexer);
}

// It starts no comment, whatever it has.
static bool string_text(TSLexer *lexer) {
  bool has_text = false;

  while (!is_end(lexer) && lexer->lookahead != '"' && lexer->lookahead != '\\') {
    has_text = true;
    next(lexer);
  }

  lexer->mark_end(lexer);
  lexer->result_symbol = STRING_TEXT;

  return has_text;
}

bool tree_sitter_gas_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  // Both are valid only after an error
  if (valid[STRING_TEXT] && !valid[LINE_START]) {
    return string_text(lexer);
  }

  unsigned blanks = 0;

  while (is_blank(lexer->lookahead)) {
    blanks++;
    lexer->advance(lexer, true);
  }

  if (!valid[COMMENT]) {
    return false;
  }

  switch (lexer->lookahead) {
  case '#':
    return hash(lexer, valid);
  case '@':
    return at(lexer, valid, blanks > 0);
  case ';':
    next(lexer);

    // One that ends a statement is next to it, and a comment is in a column of its own.
    return (valid[LINE_START] || blanks > 1) && comment(lexer);
  case '/':
    next(lexer);

    if (lexer->lookahead == '*') {
      next(lexer);

      return block_comment(lexer);
    }

    return lexer->lookahead == '/' && comment(lexer);
  default:
    return false;
  }
}

void *tree_sitter_gas_external_scanner_create(void) { return NULL; }

void tree_sitter_gas_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_gas_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_gas_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}
