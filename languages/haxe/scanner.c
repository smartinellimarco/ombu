#include "tree_sitter/parser.h"
#include <string.h>
#include <wctype.h>

enum Token { AUTOMATIC_SEMICOLON, INNER_SEMICOLON, PREPROCESSOR_TEXT, WHOLE_FLOAT, RECOVERING };

void *tree_sitter_haxe_external_scanner_create(void) { return NULL; }
void tree_sitter_haxe_external_scanner_destroy(void *payload) {}
unsigned tree_sitter_haxe_external_scanner_serialize(void *payload, char *buffer) { return 0; }
void tree_sitter_haxe_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}

static bool is_word(int32_t c) { return iswalnum(c) || c == '_'; }

static void word(TSLexer *lexer, char *out, unsigned size) {
  unsigned length = 0;

  while (is_word(lexer->lookahead)) {
    if (length < size - 1) {
      out[length++] = (char)lexer->lookahead;
    }

    lexer->advance(lexer, false);
  }

  out[length] = 0;
}

// Up to the `#else`, `#elseif` or `#end` of the same `#if`
static bool scan_text(TSLexer *lexer) {
  unsigned depth = 0;
  char name[8];

  for (;;) {
    lexer->mark_end(lexer);

    while (!lexer->eof(lexer) && lexer->lookahead != '#') {
      lexer->advance(lexer, false);
      lexer->mark_end(lexer);
    }

    if (lexer->eof(lexer)) {
      break;
    }

    lexer->advance(lexer, false);
    word(lexer, name, sizeof(name));

    if (depth == 0 && (!strcmp(name, "end") || !strcmp(name, "else") || !strcmp(name, "elseif"))) {
      break;
    }

    if (!strcmp(name, "if")) {
      depth++;
    } else if (!strcmp(name, "end")) {
      depth--;
    }
  }

  lexer->result_symbol = PREPROCESSOR_TEXT;

  return true;
}

// `if (a) b(); else c();`: the first `;` doesn't end it
static bool scan_inner(TSLexer *lexer) {
  char name[8];

  lexer->advance(lexer, false);
  lexer->mark_end(lexer);

  while (iswspace(lexer->lookahead)) {
    lexer->advance(lexer, false);
  }

  word(lexer, name, sizeof(name));
  lexer->result_symbol = INNER_SEMICOLON;

  return !strcmp(name, "else") || !strcmp(name, "catch") || !strcmp(name, "while");
}

// What ends in `}` needs no `;`. One that is missing after something else is taken as written, at the
// end of a line that the next one doesn't go on with.
static bool scan_automatic(TSLexer *lexer, bool is_new_line) {
  char name[8];

  lexer->result_symbol = AUTOMATIC_SEMICOLON;

  if (lexer->eof(lexer) || lexer->lookahead == '}') {
    return true;
  }

  if (!is_new_line) {
    return false;
  }

  if (is_word(lexer->lookahead)) {
    word(lexer, name, sizeof(name));

    return strcmp(name, "else") && strcmp(name, "catch") && strcmp(name, "in") && strcmp(name, "is");
  }

  return lexer->lookahead == '@' || lexer->lookahead == '$' || lexer->lookahead == '"' ||
         lexer->lookahead == '\'' || lexer->lookahead == '{' || lexer->lookahead == '[';
}

// `1.`, and not the start of `1...5`
static bool scan_whole_float(TSLexer *lexer) {
  while (iswdigit(lexer->lookahead) || lexer->lookahead == '_') {
    lexer->advance(lexer, false);
  }

  if (lexer->lookahead != '.') {
    return false;
  }

  lexer->advance(lexer, false);
  lexer->mark_end(lexer);
  lexer->result_symbol = WHOLE_FLOAT;

  return lexer->lookahead != '.' && !is_word(lexer->lookahead);
}

bool tree_sitter_haxe_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  bool is_new_line = false;

  if (valid[RECOVERING]) {
    return false;
  }

  if (valid[PREPROCESSOR_TEXT]) {
    return scan_text(lexer);
  }

  lexer->mark_end(lexer);

  while (iswspace(lexer->lookahead)) {
    is_new_line = is_new_line || lexer->lookahead == '\n';
    lexer->advance(lexer, true);
  }

  if (valid[WHOLE_FLOAT] && iswdigit(lexer->lookahead)) {
    return scan_whole_float(lexer);
  }

  if (valid[INNER_SEMICOLON] && lexer->lookahead == ';') {
    return scan_inner(lexer);
  }

  return valid[AUTOMATIC_SEMICOLON] && scan_automatic(lexer, is_new_line);
}
