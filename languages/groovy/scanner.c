#include "tree_sitter/parser.h"
#include <string.h>
#include <wctype.h>

enum Token { NEWLINE, NEWLINE_BEFORE_BODY, INNER_SEMICOLON, INTERPOLATION_START, INTERPOLATION_DOT, RECOVERING };

void *tree_sitter_groovy_external_scanner_create(void) { return NULL; }
void tree_sitter_groovy_external_scanner_destroy(void *payload) {}
unsigned tree_sitter_groovy_external_scanner_serialize(void *payload, char *buffer) { return 0; }
void tree_sitter_groovy_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}

static bool is_word(int32_t c) { return iswalnum(c) || c == '_' || c == '$'; }

static bool starts_word(int32_t c) { return iswalpha(c) || c == '_'; }

// The words that go on with the line above
static bool scan_joining_word(TSLexer *lexer) {
  static const char *const WORDS[] = {
    "as", "catch", "else", "extends", "finally", "implements", "in", "instanceof", "permits", "throws",
  };
  char word[12];
  unsigned length = 0;

  while (is_word(lexer->lookahead)) {
    if (length < sizeof(word) - 1) {
      word[length++] = (char)lexer->lookahead;
    }

    lexer->advance(lexer, false);
  }

  word[length] = 0;

  for (unsigned i = 0; i < sizeof(WORDS) / sizeof(WORDS[0]); i++) {
    if (!strcmp(word, WORDS[i])) {
      return true;
    }
  }

  return false;
}

// False when it's a `/` of the code
static bool skip_comment(TSLexer *lexer) {
  bool is_star = false;

  lexer->advance(lexer, false);

  if (lexer->lookahead == '/') {
    while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
      lexer->advance(lexer, false);
    }

    return true;
  }

  if (lexer->lookahead != '*') {
    return false;
  }

  lexer->advance(lexer, false);

  while (!lexer->eof(lexer) && !(is_star && lexer->lookahead == '/')) {
    is_star = lexer->lookahead == '*';
    lexer->advance(lexer, false);
  }

  lexer->advance(lexer, false);

  return true;
}

// The end of a line ends a statement, unless the next one goes on with it. It takes the line break, or
// it would be found again in the same place.
static bool scan_newline(TSLexer *lexer, const bool *valid) {
  while (iswspace(lexer->lookahead) && lexer->lookahead != '\n') {
    lexer->advance(lexer, true);
  }

  if (lexer->lookahead != '\n') {
    return false;
  }

  lexer->advance(lexer, false);
  lexer->mark_end(lexer);

  while (iswspace(lexer->lookahead) || lexer->lookahead == '/') {
    if (lexer->lookahead != '/') {
      lexer->advance(lexer, false);
    } else if (!skip_comment(lexer)) {
      return false;
    }
  }

  if (lexer->eof(lexer)) {
    return false;
  }

  if (lexer->lookahead == '{' && valid[NEWLINE_BEFORE_BODY]) {
    lexer->result_symbol = NEWLINE_BEFORE_BODY;
    return true;
  }

  lexer->result_symbol = NEWLINE;

  if (starts_word(lexer->lookahead)) {
    return !scan_joining_word(lexer);
  }

  switch (lexer->lookahead) {
    case '-':
      lexer->advance(lexer, false);
      return lexer->lookahead != '>';
    case '!':
      lexer->advance(lexer, false);
      return lexer->lookahead != '=' && !scan_joining_word(lexer);
    default:
      return lexer->lookahead > 127 || !strchr(".?:*%&|^=<>,)]};", lexer->lookahead);
  }
}

// `if (a) b(); else c()`: the `;` doesn't end the `if`
static bool scan_inner_semicolon(TSLexer *lexer) {
  static const char WORD[] = "else";
  unsigned i = 0;

  lexer->advance(lexer, false);
  lexer->mark_end(lexer);
  lexer->result_symbol = INNER_SEMICOLON;

  while (iswspace(lexer->lookahead)) {
    lexer->advance(lexer, false);
  }

  while (WORD[i] && lexer->lookahead == WORD[i]) {
    lexer->advance(lexer, false);
    i++;
  }

  return !WORD[i] && !is_word(lexer->lookahead);
}

// `$name` and `${}`: any other `$` is text
static bool scan_interpolation_start(TSLexer *lexer) {
  lexer->advance(lexer, false);
  lexer->mark_end(lexer);
  lexer->result_symbol = INTERPOLATION_START;

  return starts_word(lexer->lookahead) || lexer->lookahead == '{';
}

// The dot of `$a.b`, and not the one of `$a.`
static bool scan_interpolation_dot(TSLexer *lexer) {
  lexer->advance(lexer, false);
  lexer->mark_end(lexer);
  lexer->result_symbol = INTERPOLATION_DOT;

  return starts_word(lexer->lookahead);
}

bool tree_sitter_groovy_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  if (valid[RECOVERING]) {
    return false;
  }

  if (valid[INTERPOLATION_DOT] && lexer->lookahead == '.') {
    return scan_interpolation_dot(lexer);
  }

  if (valid[INTERPOLATION_START] && lexer->lookahead == '$') {
    return scan_interpolation_start(lexer);
  }

  if (valid[INNER_SEMICOLON] && lexer->lookahead == ';') {
    return scan_inner_semicolon(lexer);
  }

  return (valid[NEWLINE] || valid[NEWLINE_BEFORE_BODY]) && scan_newline(lexer, valid);
}
