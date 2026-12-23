#include "tree_sitter/alloc.h"
#include "tree_sitter/parser.h"
#include <string.h>

enum Token {
  REGEX,
  DIVIDE,
  SAME_LINE,
  HEREDOC_START,
  HEREDOC_BODY_START,
  HEREDOC_CONTENT,
  HEREDOC_END,
  RECOVERING,
};

enum { MAX_TAG = 64, MAX_PENDING = 8 };

typedef struct {
  bool interpolates;
  char tag[MAX_TAG];
} Heredoc;

// The heredocs whose text is still to come, the next one first.
typedef struct {
  uint8_t count;
  Heredoc heredocs[MAX_PENDING];
} Scanner;

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r'; }

static bool is_word(int32_t c) {
  return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == '_';
}

static void next(TSLexer *lexer) { lexer->advance(lexer, false); }

static void blanks(TSLexer *lexer) {
  while (is_blank(lexer->lookahead)) {
    next(lexer);
  }
}

static bool regex(TSLexer *lexer) {
  next(lexer);

  if (lexer->lookahead == '*') {
    return false;
  }

  while (lexer->lookahead != '/') {
    if (lexer->eof(lexer) || lexer->lookahead == '\n') {
      return false;
    }

    if (lexer->lookahead == '\\') {
      next(lexer);
    }

    next(lexer);
  }

  next(lexer);
  lexer->mark_end(lexer);
  lexer->result_symbol = REGEX;

  return true;
}

// @(END), @("END") and @("END":json/tn)
static bool heredoc_start(Scanner *scanner, TSLexer *lexer) {
  next(lexer);

  if (lexer->lookahead != '(' || scanner->count == MAX_PENDING) {
    return false;
  }

  next(lexer);
  blanks(lexer);

  Heredoc *heredoc = &scanner->heredocs[scanner->count];
  unsigned size = 0;

  heredoc->interpolates = lexer->lookahead == '"';

  if (heredoc->interpolates) {
    next(lexer);
  }

  while (!lexer->eof(lexer) && !strchr("\":/)\n", (char)lexer->lookahead)) {
    if (size < MAX_TAG - 1) {
      heredoc->tag[size++] = (char)lexer->lookahead;
    }

    next(lexer);
  }

  while (!heredoc->interpolates && size > 0 && heredoc->tag[size - 1] == ' ') {
    size--;
  }

  heredoc->tag[size] = 0;

  while (lexer->lookahead != ')') {
    if (lexer->eof(lexer) || lexer->lookahead == '\n') {
      return false;
    }

    next(lexer);
  }

  if (size == 0) {
    return false;
  }

  next(lexer);
  lexer->mark_end(lexer);
  lexer->result_symbol = HEREDOC_START;
  scanner->count++;

  return true;
}

// `| END`, `|- END`, `- END` or `END`, alone in its line.
static bool is_end(Heredoc *heredoc, TSLexer *lexer) {
  blanks(lexer);

  if (lexer->lookahead == '|') {
    next(lexer);
    blanks(lexer);
  }

  if (lexer->lookahead == '-') {
    next(lexer);
    blanks(lexer);
  }

  for (const char *c = heredoc->tag; *c; c++) {
    if (lexer->lookahead != (unsigned char)*c) {
      return false;
    }

    next(lexer);
  }

  return !is_word(lexer->lookahead);
}

static bool heredoc_text(Scanner *scanner, TSLexer *lexer) {
  Heredoc *heredoc = &scanner->heredocs[0];
  bool any = false;

  lexer->result_symbol = HEREDOC_CONTENT;

  while (!lexer->eof(lexer)) {
    if (lexer->get_column(lexer) == 0) {
      lexer->mark_end(lexer);

      if (is_end(heredoc, lexer)) {
        if (any) {
          return true;
        }

        lexer->mark_end(lexer);
        lexer->result_symbol = HEREDOC_END;
        scanner->count--;
        memmove(scanner->heredocs, scanner->heredocs + 1, scanner->count * sizeof(Heredoc));

        return true;
      }

      any = any || lexer->get_column(lexer) > 0;
    }

    if (heredoc->interpolates && lexer->lookahead == '$') {
      lexer->mark_end(lexer);
      next(lexer);

      if (lexer->lookahead == '{' || lexer->lookahead == ':' || is_word(lexer->lookahead)) {
        return any;
      }
    } else if (!lexer->eof(lexer)) {
      next(lexer);
    }

    any = true;
  }

  lexer->mark_end(lexer);

  return any;
}

bool tree_sitter_puppet_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  Scanner *scanner = payload;

  if (valid[RECOVERING]) {
    return false;
  }

  if (valid[HEREDOC_CONTENT]) {
    return scanner->count > 0 && heredoc_text(scanner, lexer);
  }

  if (valid[SAME_LINE]) {
    lexer->mark_end(lexer);
  }

  bool is_same_line = true;

  while (is_blank(lexer->lookahead) || lexer->lookahead == '\n') {
    if (lexer->lookahead == '\n') {
      is_same_line = false;

      if (valid[HEREDOC_BODY_START] && scanner->count > 0) {
        lexer->advance(lexer, true);
        lexer->mark_end(lexer);
        lexer->result_symbol = HEREDOC_BODY_START;

        return true;
      }
    }

    lexer->advance(lexer, true);
  }

  if (lexer->lookahead == '(' && valid[SAME_LINE] && is_same_line) {
    lexer->result_symbol = SAME_LINE;

    return true;
  }

  if (lexer->lookahead == '/' && valid[REGEX] && !valid[DIVIDE]) {
    return regex(lexer);
  }

  return lexer->lookahead == '@' && valid[HEREDOC_START] && heredoc_start(scanner, lexer);
}

void *tree_sitter_puppet_external_scanner_create(void) { return ts_calloc(1, sizeof(Scanner)); }

void tree_sitter_puppet_external_scanner_destroy(void *payload) { ts_free(payload); }

unsigned tree_sitter_puppet_external_scanner_serialize(void *payload, char *buffer) {
  Scanner *scanner = payload;
  unsigned size = 1 + scanner->count * sizeof(Heredoc);

  memcpy(buffer, scanner, size);

  return size;
}

void tree_sitter_puppet_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
  memset(payload, 0, sizeof(Scanner));

  if (length > 0) {
    memcpy(payload, buffer, length);
  }
}
