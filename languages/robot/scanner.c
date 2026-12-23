#include "tree_sitter/parser.h"

enum { NEWLINE, END, SEPARATOR, BEFORE_ELSE, ELLIPSES, SETTING_OPEN, ITEM_OPEN, TEXT_SIGN };

static bool blank(TSLexer *lexer) {
  return lexer->lookahead == ' ' || lexer->lookahead == '\t' || lexer->lookahead == '\r';
}

static bool line_end(TSLexer *lexer) { return lexer->lookahead == '\n' || lexer->eof(lexer); }

static void skip(TSLexer *lexer) { lexer->advance(lexer, true); }

static void advance(TSLexer *lexer) { lexer->advance(lexer, false); }

// What is marked is the start of the first line with something in it.
static void skip_blank_lines(TSLexer *lexer) {
  while (blank(lexer) || lexer->lookahead == '\n') {
    bool ends = lexer->lookahead == '\n';

    skip(lexer);

    if (ends) lexer->mark_end(lexer);
  }

  if (lexer->eof(lexer)) lexer->mark_end(lexer);
}

static void skip_comments(TSLexer *lexer) {
  while (lexer->lookahead == '#') {
    while (!line_end(lexer)) skip(lexer);

    while (blank(lexer) || lexer->lookahead == '\n') skip(lexer);
  }
}

static bool word(TSLexer *lexer, const char *word) {
  for (; *word; word++) {
    if (lexer->lookahead != *word) return false;

    advance(lexer);
  }

  return true;
}

static bool scan_newline(TSLexer *lexer, const bool *valid) {
  skip_blank_lines(lexer);

  lexer->result_symbol = NEWLINE;

  if (!valid[ELLIPSES]) return true;

  bool commented = lexer->lookahead == '#';

  skip_comments(lexer);

  if (!word(lexer, "...") || !(blank(lexer) || line_end(lexer))) return true;

  if (commented) return false;

  lexer->mark_end(lexer);
  lexer->result_symbol = ELLIPSES;

  return true;
}

// A body ends where a line starts in the first column. The comments of that column are of what comes
// after, unless the body goes on below them.
static bool scan_end(TSLexer *lexer) {
  skip_comments(lexer);

  lexer->result_symbol = END;

  return lexer->get_column(lexer) == 0 || lexer->eof(lexer);
}

// A cell goes on after one space, and ends in two or in a tab.
static bool cell_goes_on(TSLexer *lexer) {
  if (lexer->lookahead == ' ') advance(lexer);

  return !blank(lexer) && !line_end(lexer);
}

// `[Tags]`, which is a whole cell
static bool scan_setting_open(TSLexer *lexer) {
  int32_t last = 0;

  advance(lexer);
  lexer->mark_end(lexer);
  lexer->result_symbol = SETTING_OPEN;

  while (cell_goes_on(lexer)) {
    last = lexer->lookahead;
    advance(lexer);
  }

  return last == ']';
}

// Whether what has just been opened is closed in the same cell
static bool closes(TSLexer *lexer, int32_t open, int32_t close) {
  unsigned depth = 1;

  while (depth > 0 && cell_goes_on(lexer)) {
    if (lexer->lookahead == open) depth++;

    if (lexer->lookahead == close) depth--;

    if (lexer->lookahead == '\\') advance(lexer);

    advance(lexer);
  }

  return depth == 0;
}

// The `[` of `${a}[b]`
static bool scan_item_open(TSLexer *lexer) {
  advance(lexer);
  lexer->mark_end(lexer);
  lexer->result_symbol = ITEM_OPEN;

  return closes(lexer, '[', ']');
}

// The `$` of a `${` that isn't closed, which is text
static bool scan_open_variable(TSLexer *lexer) {
  advance(lexer);
  lexer->mark_end(lexer);
  lexer->result_symbol = TEXT_SIGN;

  if (lexer->lookahead != '{') return false;

  advance(lexer);

  return !closes(lexer, '{', '}');
}

// The `#` of `${a}#b`, which isn't a comment
static bool scan_hash(TSLexer *lexer) {
  advance(lexer);
  lexer->mark_end(lexer);
  lexer->result_symbol = TEXT_SIGN;

  return true;
}

static bool sign(TSLexer *lexer) {
  return lexer->lookahead == '$' || lexer->lookahead == '@' || lexer->lookahead == '&' ||
         lexer->lookahead == '%';
}

static bool scan_separator(TSLexer *lexer, const bool *valid) {
  lexer->mark_end(lexer);
  lexer->result_symbol = SEPARATOR;

  if (valid[BEFORE_ELSE] && word(lexer, "ELSE")) {
    if (lexer->lookahead == ' ') advance(lexer);

    if (blank(lexer) || lexer->lookahead == 'I') {
      lexer->result_symbol = BEFORE_ELSE;
      return true;
    }
  }

  return valid[SEPARATOR];
}

bool tree_sitter_robot_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  unsigned width = 0;

  while (blank(lexer)) {
    width += lexer->lookahead == '\t' ? 2 : 1;
    skip(lexer);
  }

  if (line_end(lexer) && valid[NEWLINE]) return scan_newline(lexer, valid);

  if (valid[END]) {
    skip_blank_lines(lexer);

    if (lexer->get_column(lexer) == 0 || lexer->eof(lexer)) return scan_end(lexer);

    if (lexer->lookahead == '#') return false;
  }

  if (lexer->lookahead == '[' && valid[SETTING_OPEN]) return scan_setting_open(lexer);

  if (lexer->lookahead == '[' && valid[ITEM_OPEN] && width == 0) return scan_item_open(lexer);

  if (lexer->lookahead == '#' && valid[TEXT_SIGN] && width < 2 && lexer->get_column(lexer) > width) {
    return scan_hash(lexer);
  }

  if (line_end(lexer) || lexer->lookahead == '#') return false;

  if (width > 1 && (valid[SEPARATOR] || valid[BEFORE_ELSE])) return scan_separator(lexer, valid);

  return sign(lexer) && scan_open_variable(lexer);
}

void *tree_sitter_robot_external_scanner_create(void) { return NULL; }

void tree_sitter_robot_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_robot_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_robot_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}
