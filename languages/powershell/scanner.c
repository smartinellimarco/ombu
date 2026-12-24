#include "tree_sitter/parser.h"

#include <wctype.h>

enum { NEWLINE, BESIDE, MEMBER_NEXT, INDEX_NEXT, POINT, RECOVERY };

void *tree_sitter_powershell_external_scanner_create(void) { return NULL; }
void tree_sitter_powershell_external_scanner_destroy(void *payload) {}
unsigned tree_sitter_powershell_external_scanner_serialize(void *payload, char *buffer) { return 0; }
void tree_sitter_powershell_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}

static bool is_name(int32_t c) { return iswalnum(c) || c == '_'; }

static bool is_break(int32_t c) { return c == '\n' || c == '\r'; }

static bool ends_text(int32_t c) {
  switch (c) {
    case 0: case '{': case '}': case '(': case ')': case ';': case ',': case '|': case '&': case '<': case '>':
      return true;
    default:
      return iswspace(c);
  }
}

static bool starts_member(int32_t c) {
  return is_name(c) || is_break(c) || c == '$' || c == '(' || c == '{' || c == '"' || c == '\'';
}

static bool found(TSLexer *lexer, int symbol) {
  lexer->result_symbol = symbol;
  return true;
}

// What goes after a value with no blank between
static bool scan_beside(TSLexer *lexer, const bool *valid) {
  int32_t first = lexer->lookahead;
  if (lexer->eof(lexer) || ends_text(first)) return false;

  lexer->mark_end(lexer);

  if (first == '[' && valid[INDEX_NEXT]) return found(lexer, INDEX_NEXT);

  lexer->advance(lexer, false);
  int32_t second = lexer->lookahead;

  if (first == '?' && second == '[' && valid[INDEX_NEXT]) return found(lexer, INDEX_NEXT);

  if (valid[MEMBER_NEXT]) {
    // `$a. b` is a member too, but for in the arguments of a command
    bool apart = iswspace(second) && !valid[BESIDE] && !valid[POINT];
    if (first == '.' && (starts_member(second) || apart)) return found(lexer, MEMBER_NEXT);
    if (first == ':' && second == ':') return found(lexer, MEMBER_NEXT);
    if (first == '?' && second == '.') return found(lexer, MEMBER_NEXT);
  }

  if (valid[POINT] && first == '.' && second != '.') {
    lexer->mark_end(lexer);
    return found(lexer, POINT);
  }

  // A ` at the end of a line
  if (first == '`' && is_break(second)) return false;

  return valid[BESIDE] && found(lexer, BESIDE);
}

static void skip_blanks_and_comments(TSLexer *lexer) {
  for (;;) {
    while (iswspace(lexer->lookahead)) lexer->advance(lexer, false);

    if (lexer->lookahead == '#') {
      while (!lexer->eof(lexer) && lexer->lookahead != '\n') lexer->advance(lexer, false);
      continue;
    }

    if (lexer->lookahead != '<') return;
    lexer->advance(lexer, false);
    if (lexer->lookahead != '#') return;

    int32_t last = 0;
    while (!lexer->eof(lexer) && !(last == '#' && lexer->lookahead == '>')) {
      last = lexer->lookahead;
      lexer->advance(lexer, false);
    }
    lexer->advance(lexer, false);
  }
}

// `else`, `elseif`, `catch` and `finally` go on with a statement of the lines before
static bool goes_on(TSLexer *lexer) {
  static const char *const WORDS[] = {"else", "elseif", "catch", "finally"};
  char word[9];
  unsigned length = 0;

  while (is_name(lexer->lookahead) && length < sizeof word - 1) {
    word[length++] = (char)towlower(lexer->lookahead);
    lexer->advance(lexer, false);
  }
  word[length] = 0;

  for (unsigned i = 0; i < 4; i++) {
    unsigned at = 0;
    while (WORDS[i][at] && WORDS[i][at] == word[at]) at++;
    if (!WORDS[i][at] && !word[at] && !is_name(lexer->lookahead) && lexer->lookahead != '-') return true;
  }

  return false;
}

static bool scan_newline(TSLexer *lexer) {
  while (iswspace(lexer->lookahead) && !is_break(lexer->lookahead)) lexer->advance(lexer, true);
  if (!is_break(lexer->lookahead)) return false;

  if (lexer->lookahead == '\r') lexer->advance(lexer, false);
  if (lexer->lookahead == '\n') lexer->advance(lexer, false);
  lexer->mark_end(lexer);

  skip_blanks_and_comments(lexer);
  if (lexer->lookahead == '|' || goes_on(lexer)) return false;

  return found(lexer, NEWLINE);
}

bool tree_sitter_powershell_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  bool beside = valid[BESIDE] || valid[MEMBER_NEXT] || valid[INDEX_NEXT] || valid[POINT];

  if (beside && !valid[RECOVERY] && !iswspace(lexer->lookahead)) return scan_beside(lexer, valid);

  return valid[NEWLINE] && scan_newline(lexer);
}
