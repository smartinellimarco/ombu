#include "tree_sitter/parser.h"
#include <string.h>

enum Token { FUNCTION_END };

static void next(TSLexer *lexer) { lexer->advance(lexer, false); }

// Over the rest of a line, with the ones it goes on in after a `\`.
static void skip_line(TSLexer *lexer) {
  while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
    bool is_mark = lexer->lookahead == '\\';

    next(lexer);

    if (is_mark && lexer->lookahead == '\r') {
      next(lexer);
    }

    if (is_mark && lexer->lookahead == '\n') {
      next(lexer);
    }
  }
}

static void skip_block_comment(TSLexer *lexer) {
  int32_t last = 0;

  while (!lexer->eof(lexer) && !(last == '*' && lexer->lookahead == '/')) {
    last = lexer->lookahead;
    next(lexer);
  }

  next(lexer);
}

// Over blanks, comments and the lines of the preprocessor, up to the first word.
static void skip_what_says_nothing(TSLexer *lexer) {
  while (!lexer->eof(lexer)) {
    int32_t c = lexer->lookahead;

    if (c == ' ' || c == '\t' || c == '\r' || c == '\f' || c == '\n' || c == ';') {
      next(lexer);
    } else if (c == '#') {
      skip_line(lexer);
    } else if (c == '/') {
      next(lexer);

      if (lexer->lookahead == '*') {
        next(lexer);
        skip_block_comment(lexer);
      } else {
        skip_line(lexer);
      }
    } else {
      return;
    }
  }
}

static bool is_a_start(TSLexer *lexer) {
  char word[6] = {0};

  for (unsigned i = 0; i < 5 && lexer->lookahead >= 'A' && lexer->lookahead <= 'Z'; i++) {
    word[i] = (char)lexer->lookahead;
    next(lexer);
  }

  bool is_whole = lexer->lookahead == ' ' || lexer->lookahead == '\t';

  return is_whole && (strcmp(word, "TEXT") == 0 || strcmp(word, "DATA") == 0 || strcmp(word, "GLOBL") == 0);
}

void *tree_sitter_goasm_external_scanner_create(void) { return NULL; }

void tree_sitter_goasm_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_goasm_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_goasm_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}

bool tree_sitter_goasm_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid_symbols) {
  if (!valid_symbols[FUNCTION_END]) {
    return false;
  }

  while (lexer->lookahead == ' ' || lexer->lookahead == '\t' || lexer->lookahead == '\r') {
    lexer->advance(lexer, true);
  }

  if (!lexer->eof(lexer) && lexer->lookahead != '\n') {
    return false;
  }

  lexer->mark_end(lexer);
  skip_what_says_nothing(lexer);
  lexer->result_symbol = FUNCTION_END;

  return lexer->eof(lexer) || is_a_start(lexer);
}
