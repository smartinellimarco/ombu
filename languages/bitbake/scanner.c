#include "tree_sitter/parser.h"

enum Token { DOUBLE_QUOTED, SINGLE_QUOTED, SHELL_TEXT, PYTHON_BODY, DEFINITION_BODY, RECOVERING };

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r'; }

static void next(TSLexer *lexer) { lexer->advance(lexer, false); }

static bool at_end_of_line(TSLexer *lexer) { return lexer->eof(lexer) || lexer->lookahead == '\n'; }

static void blanks(TSLexer *lexer) {
  while (is_blank(lexer->lookahead)) {
    next(lexer);
  }
}

static void rest_of_line(TSLexer *lexer) {
  while (!at_end_of_line(lexer)) {
    next(lexer);
  }
}

// From after a `\`: whether the line goes on in the next one.
static bool goes_on(TSLexer *lexer) {
  if (lexer->lookahead == '\r') {
    next(lexer);
  }

  if (lexer->lookahead != '\n') {
    return false;
  }

  next(lexer);

  return true;
}

// The text of a value up to a `${`, to the last quote of the line, or to its end when there is none.
static bool quoted(TSLexer *lexer, int32_t quote) {
  bool has_text = false;
  bool has_quote = false;
  bool is_quote_first = lexer->lookahead == quote;

  while (!at_end_of_line(lexer)) {
    int32_t c = lexer->lookahead;

    if (c == '$' || c == quote) {
      lexer->mark_end(lexer);
    }

    next(lexer);

    if (c == '$' && lexer->lookahead == '{') {
      return has_text;
    }

    if (c == quote) {
      has_quote = true;
      is_quote_first &= !has_text;
    }

    if (c == '\\') {
      goes_on(lexer);
    }

    has_text = true;
  }

  if (!has_quote) {
    lexer->mark_end(lexer);
  }

  return has_text && !is_quote_first;
}

// The lines of a task, up to a `}` that has its line for itself. Those of the shell stop at a `${@` too.
static bool body(TSLexer *lexer, bool is_shell) {
  bool is_start = lexer->get_column(lexer) == 0;
  bool has_text = false;

  while (!lexer->eof(lexer)) {
    int32_t c = lexer->lookahead;

    if ((is_start && c == '}') || (is_shell && c == '$')) {
      lexer->mark_end(lexer);
    }

    next(lexer);

    if (is_start && c == '}') {
      blanks(lexer);

      if (at_end_of_line(lexer)) {
        return has_text;
      }
    }

    if (is_shell && c == '$' && lexer->lookahead == '{') {
      next(lexer);

      if (lexer->lookahead == '@') {
        return has_text;
      }
    }

    is_start = c == '\n';
    has_text = true;
  }

  lexer->mark_end(lexer);

  return has_text;
}

// What is after the name of a `def`, and the lines below it that aren't at the margin.
static bool definition(TSLexer *lexer) {
  rest_of_line(lexer);
  lexer->mark_end(lexer);

  while (lexer->lookahead == '\n') {
    next(lexer);

    bool is_inside = is_blank(lexer->lookahead);

    blanks(lexer);

    bool has_text = !at_end_of_line(lexer);

    if (has_text && !is_inside && lexer->lookahead != '#') {
      break;
    }

    rest_of_line(lexer);

    if (has_text && is_inside) {
      lexer->mark_end(lexer);
    }
  }

  return true;
}

static bool found(TSLexer *lexer, enum Token token, bool is_there) {
  lexer->result_symbol = token;

  return is_there;
}

void *tree_sitter_bitbake_external_scanner_create(void) { return NULL; }

void tree_sitter_bitbake_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_bitbake_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_bitbake_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}

bool tree_sitter_bitbake_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  if (valid[RECOVERING]) {
    return false;
  }

  if (valid[DOUBLE_QUOTED]) {
    return found(lexer, DOUBLE_QUOTED, quoted(lexer, '"'));
  }

  if (valid[SINGLE_QUOTED]) {
    return found(lexer, SINGLE_QUOTED, quoted(lexer, '\''));
  }

  if (valid[SHELL_TEXT]) {
    return found(lexer, SHELL_TEXT, body(lexer, true));
  }

  if (valid[PYTHON_BODY]) {
    return found(lexer, PYTHON_BODY, body(lexer, false));
  }

  return valid[DEFINITION_BODY] && found(lexer, DEFINITION_BODY, definition(lexer));
}
