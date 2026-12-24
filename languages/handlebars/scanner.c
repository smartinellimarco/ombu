#include "tree_sitter/parser.h"

enum Token { CONTENT, RAW_CONTENT };

void *tree_sitter_handlebars_external_scanner_create(void) { return 0; }

void tree_sitter_handlebars_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_handlebars_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_handlebars_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r' || c == '\n'; }

static void advance(TSLexer *lexer) { lexer->advance(lexer, false); }

static unsigned skip_run(TSLexer *lexer, int32_t c) {
  unsigned count = 0;

  while (lexer->lookahead == c) {
    advance(lexer);
    count++;
  }

  return count;
}

static void skip_blanks(TSLexer *lexer) {
  while (is_blank(lexer->lookahead)) {
    advance(lexer);
  }
}

// `as |a b|>`, the names a tag of Ember gives to what is inside
static bool scan_block_params(TSLexer *lexer) {
  if (lexer->lookahead != 'a') {
    return false;
  }

  advance(lexer);

  if (lexer->lookahead != 's') {
    return false;
  }

  advance(lexer);
  skip_blanks(lexer);

  if (lexer->lookahead != '|') {
    return false;
  }

  advance(lexer);

  while (lexer->lookahead != '|') {
    if (lexer->eof(lexer) || lexer->lookahead == '<' || lexer->lookahead == '>' || lexer->lookahead == '{') {
      return false;
    }

    advance(lexer);
  }

  advance(lexer);
  skip_blanks(lexer);

  return lexer->lookahead == '>';
}

// The text up to a `{{` with no backslash before it
static bool scan_content(TSLexer *lexer) {
  bool any = false;
  bool after_blank = true;

  lexer->result_symbol = CONTENT;

  while (!lexer->eof(lexer)) {
    lexer->mark_end(lexer);

    if (lexer->lookahead == '{') {
      if (skip_run(lexer, '{') > 1) {
        return any;
      }

      after_blank = false;
    } else if (lexer->lookahead == '\\') {
      bool escapes = skip_run(lexer, '\\') % 2 == 1;

      if (escapes) {
        skip_run(lexer, '{');
      }

      after_blank = false;
    } else if (lexer->lookahead == 'a' && after_blank) {
      if (scan_block_params(lexer)) {
        return any;
      }

      after_blank = false;
    } else {
      after_blank = is_blank(lexer->lookahead);
      advance(lexer);
    }

    any = true;
  }

  lexer->mark_end(lexer);

  return any;
}

// All up to `{{{{/`
static bool scan_raw_content(TSLexer *lexer) {
  bool any = false;

  lexer->result_symbol = RAW_CONTENT;

  while (!lexer->eof(lexer)) {
    lexer->mark_end(lexer);

    if (lexer->lookahead == '{') {
      if (skip_run(lexer, '{') == 4 && lexer->lookahead == '/') {
        return any;
      }
    } else {
      advance(lexer);
    }

    any = true;
  }

  lexer->mark_end(lexer);

  return any;
}

bool tree_sitter_handlebars_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  bool recovering = valid[CONTENT] && valid[RAW_CONTENT];

  if (recovering) {
    return lexer->lookahead == '<' && scan_content(lexer);
  }

  if (valid[RAW_CONTENT]) {
    return scan_raw_content(lexer);
  }

  return valid[CONTENT] && scan_content(lexer);
}
