#include "tree_sitter/alloc.h"
#include "tree_sitter/parser.h"
#include <string.h>

enum Token { LESS, SELECTOR, HEREDOC_START, HEREDOC_CONTENT, HEREDOC_END, RECOVERING };

#define NAME_SIZE 64

// The word that closes the document that is open.
typedef struct {
  char name[NAME_SIZE];
} Scanner;

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r' || c == '\n'; }

static bool is_lower(int32_t c) { return c >= 'a' && c <= 'z'; }

static bool is_upper(int32_t c) { return c >= 'A' && c <= 'Z'; }

static bool is_of_word(int32_t c) { return is_lower(c) || is_upper(c) || (c >= '0' && c <= '9') || c == '_'; }

static void next(TSLexer *lexer) { lexer->advance(lexer, false); }

static bool heredoc_start(Scanner *scanner, TSLexer *lexer) {
  next(lexer);

  if (lexer->lookahead != '~' && lexer->lookahead != '#' && lexer->lookahead != '-') {
    return false;
  }

  next(lexer);
  lexer->mark_end(lexer);

  unsigned size = 0;

  while (size < NAME_SIZE - 1 && is_of_word(lexer->lookahead)) {
    scanner->name[size++] = (char)lexer->lookahead;
    next(lexer);
  }

  scanner->name[size] = 0;
  lexer->result_symbol = HEREDOC_START;

  return size > 0;
}

// The text of a document goes up to its word, or up to an interpolation.
static bool heredoc(Scanner *scanner, TSLexer *lexer) {
  bool has_text = false;

  lexer->result_symbol = HEREDOC_CONTENT;

  while (!lexer->eof(lexer)) {
    lexer->mark_end(lexer);

    unsigned i = 0;

    while (scanner->name[i] != 0 && lexer->lookahead == scanner->name[i]) {
      next(lexer);
      i++;
    }

    if (scanner->name[i] == 0 && has_text) {
      return true;
    }

    if (scanner->name[i] == 0) {
      scanner->name[0] = 0;
      lexer->mark_end(lexer);
      lexer->result_symbol = HEREDOC_END;

      return true;
    }

    int32_t last = lexer->lookahead;

    if (i == 0) {
      next(lexer);
    }

    if (last == '#' && lexer->lookahead == '{') {
      return has_text;
    }

    // `\#{` is text.
    if (last == '\\') {
      next(lexer);
    }

    has_text = true;
  }

  lexer->mark_end(lexer);

  return has_text;
}

static bool less(Scanner *scanner, TSLexer *lexer, const bool *valid, bool is_other_line) {
  next(lexer);
  lexer->mark_end(lexer);

  if (lexer->lookahead == '<') {
    return valid[HEREDOC_START] && heredoc_start(scanner, lexer);
  }

  bool is_tag = is_lower(lexer->lookahead) || is_upper(lexer->lookahead) || lexer->lookahead == '/' ||
                lexer->lookahead == '>' || lexer->lookahead == '=';

  lexer->result_symbol = LESS;

  return valid[LESS] && !is_other_line && !is_tag;
}

// `a:hover {` is one, and `color: red;` and `if (a) {` aren't.
static bool selector(TSLexer *lexer) {
  if (lexer->lookahead == '@' || lexer->lookahead == '}' || lexer->lookahead == ',' || lexer->lookahead == '{') {
    return false;
  }

  char word[5] = {0};
  unsigned size = 0;
  bool is_marked = false;

  while (is_of_word(lexer->lookahead)) {
    if (size < 4) {
      word[size] = (char)lexer->lookahead;
    }

    size++;
    next(lexer);
  }

  if (is_blank(lexer->lookahead) || lexer->lookahead == '(') {
    if ((size == 2 && strcmp(word, "if") == 0) || (size == 4 && strcmp(word, "case") == 0)) {
      return false;
    }
  }

  lexer->mark_end(lexer);

  while (!lexer->eof(lexer)) {
    switch (lexer->lookahead) {
    case ';':
    case '}':
      return false;
    case '{':
      lexer->result_symbol = SELECTOR;

      return true;
    case '#':
      next(lexer);

      if (lexer->lookahead == '{') {
        return false;
      }

      break;
    case ',':
      // What is after it says if it is one of a list, or a value.
      is_marked = true;
      next(lexer);
      break;
    default: {
      bool is_text = !is_blank(lexer->lookahead);

      next(lexer);

      if (is_text && !is_marked) {
        lexer->mark_end(lexer);
      }
    }
    }
  }

  return false;
}

bool tree_sitter_mint_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  Scanner *scanner = payload;

  if (valid[RECOVERING]) {
    return false;
  }

  if (valid[HEREDOC_CONTENT] && scanner->name[0] != 0) {
    return heredoc(scanner, lexer);
  }

  bool is_other_line = false;

  while (is_blank(lexer->lookahead)) {
    is_other_line |= lexer->lookahead == '\n';
    lexer->advance(lexer, true);
  }

  if (lexer->lookahead == '<') {
    return less(scanner, lexer, valid, is_other_line);
  }

  if (valid[SELECTOR] && lexer->lookahead != '/') {
    return selector(lexer);
  }

  return false;
}

unsigned tree_sitter_mint_external_scanner_serialize(void *payload, char *buffer) {
  Scanner *scanner = payload;
  unsigned size = (unsigned)strlen(scanner->name);

  memcpy(buffer, scanner->name, size);

  return size;
}

void tree_sitter_mint_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
  Scanner *scanner = payload;

  if (length > 0) {
    memcpy(scanner->name, buffer, length);
  }

  scanner->name[length] = 0;
}

void *tree_sitter_mint_external_scanner_create(void) { return ts_calloc(1, sizeof(Scanner)); }

void tree_sitter_mint_external_scanner_destroy(void *payload) { ts_free(payload); }
