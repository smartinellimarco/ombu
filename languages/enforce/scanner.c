#include "tree_sitter/parser.h"

#include <string.h>

enum Token { LINE_END, ITEM, ELSE_OF_REST, ELSE, REST, RECOVERING };

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r' || c == '\f'; }

static bool is_letter(int32_t c) { return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c == '_'; }

static void next(TSLexer *lexer) { lexer->advance(lexer, false); }

static void skip_line(TSLexer *lexer) {
  while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
    next(lexer);
  }
}

static void skip_string(TSLexer *lexer) {
  next(lexer);

  while (!lexer->eof(lexer) && lexer->lookahead != '\n' && lexer->lookahead != '"') {
    if (lexer->lookahead == '\\') {
      next(lexer);
    }

    next(lexer);
  }

  next(lexer);
}

// From its `/`. False when it was only a sign.
static bool skip_comment(TSLexer *lexer) {
  next(lexer);

  if (lexer->lookahead == '/') {
    skip_line(lexer);
    return true;
  }

  if (lexer->lookahead != '*') {
    return false;
  }

  next(lexer);

  for (int32_t before = 0; !lexer->eof(lexer) && !(before == '*' && lexer->lookahead == '/');) {
    before = lexer->lookahead;
    next(lexer);
  }

  next(lexer);

  return true;
}

// The word of a directive, from its `#`
static void read_directive(TSLexer *lexer, char word[8]) {
  unsigned length = 0;

  next(lexer);

  while (is_letter(lexer->lookahead)) {
    if (length < 7) {
      word[length++] = (char)lexer->lookahead;
    }

    next(lexer);
  }

  word[length] = 0;
}

// Up to the `#endif` of the branch, and it stays out of what is marked. Answers the brackets it leaves open.
static int skip_branch(TSLexer *lexer, bool marks) {
  int brackets = 0;
  int inside = 0;

  while (!lexer->eof(lexer)) {
    int32_t c = lexer->lookahead;

    if (c == '#') {
      char word[8];

      if (marks) {
        lexer->mark_end(lexer);
      }

      read_directive(lexer, word);

      if (strncmp(word, "if", 2) == 0) {
        inside++;
      } else if (strcmp(word, "endif") == 0 && inside-- == 0) {
        break;
      }
    } else if (c == '"') {
      skip_string(lexer);
    } else if (c == '/') {
      skip_comment(lexer);
    } else {
      brackets += (c == '{' || c == '(') - (c == '}' || c == ')');
      next(lexer);
    }
  }

  return brackets;
}

// What ends with the line is what doesn't go on in the next one, with an operator or a body
static bool ends_here(TSLexer *lexer, bool has_line) {
  while (!lexer->eof(lexer)) {
    int32_t c = lexer->lookahead;

    if (c == '\n' || is_blank(c)) {
      has_line = has_line || c == '\n';
      next(lexer);
    } else if (c == '/') {
      if (!skip_comment(lexer)) {
        return false;
      }
    } else if (c == '#') {
      char word[8];

      read_directive(lexer, word);

      if (strcmp(word, "else") == 0) {
        skip_branch(lexer, false);
      }

      skip_line(lexer);
    } else {
      return c == '}' || (has_line && (is_letter(c) || c == '~' || (c >= '0' && c <= '9')));
    }
  }

  return true;
}

// A branch is the second one of something cut in two when what is before it isn't whole, or when it leaves a bracket
// open. The token that says so has no width, since it is known after having read it all.
bool tree_sitter_enforce_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  if (valid[RECOVERING]) {
    return false;
  }

  lexer->mark_end(lexer);

  if (valid[REST]) {
    lexer->result_symbol = REST;
    skip_branch(lexer, true);

    return true;
  }

  bool has_line = false;
  bool cuts = false;

  while (is_blank(lexer->lookahead) || lexer->lookahead == '\n') {
    has_line = has_line || lexer->lookahead == '\n';
    lexer->advance(lexer, true);
  }

  if (valid[ELSE]) {
    char word[8];

    read_directive(lexer, word);
    lexer->mark_end(lexer);
    lexer->result_symbol = ELSE;

    return true;
  }

  if (lexer->lookahead == '#' && valid[ELSE_OF_REST]) {
    char word[8];

    read_directive(lexer, word);

    if (strcmp(word, "else") == 0) {
      cuts = skip_branch(lexer, false) != 0 || !valid[ITEM];
    }

    skip_line(lexer);
  }

  if (valid[LINE_END] && ends_here(lexer, has_line)) {
    lexer->result_symbol = LINE_END;

    return true;
  }

  lexer->result_symbol = ELSE_OF_REST;

  return cuts;
}

void *tree_sitter_enforce_external_scanner_create(void) { return NULL; }

void tree_sitter_enforce_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_enforce_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_enforce_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}
