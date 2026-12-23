#include "tree_sitter/parser.h"

#include <string.h>

enum TokenType { SEPARATOR, REGION_START, RECOVERY };

void *tree_sitter_mlir_external_scanner_create(void) { return NULL; }

void tree_sitter_mlir_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_mlir_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_mlir_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}

static void advance(TSLexer *lexer) { lexer->advance(lexer, false); }

static bool is_letter(int32_t c) { return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c == '_'; }

static bool is_digit(int32_t c) { return c >= '0' && c <= '9'; }

static bool is_name(int32_t c) { return is_letter(c) || is_digit(c) || c == '$' || c == '.'; }

// It says if there was a line break. The comments are blanks.
static bool skip_blanks(TSLexer *lexer) {
  bool new_line = false;

  while (true) {
    int32_t c = lexer->lookahead;

    if (c == '\n') {
      new_line = true;
      advance(lexer);
    } else if (c == ' ' || c == '\t' || c == '\r' || c == '\f') {
      advance(lexer);
    } else if (c == '/') {
      advance(lexer);

      if (lexer->lookahead != '/') {
        return false;
      }

      while (lexer->lookahead != '\n' && !lexer->eof(lexer)) {
        advance(lexer);
      }
    } else {
      return new_line;
    }
  }
}

static void skip_name(TSLexer *lexer) {
  while (is_name(lexer->lookahead) || lexer->lookahead == '-') {
    advance(lexer);
  }
}

static bool is_equals(TSLexer *lexer) {
  if (lexer->lookahead != '=') {
    return false;
  }

  advance(lexer);

  return lexer->lookahead != '=';
}

static void skip_string(TSLexer *lexer) {
  advance(lexer);

  while (lexer->lookahead != '"' && lexer->lookahead != '\n' && !lexer->eof(lexer)) {
    if (lexer->lookahead == '\\') {
      advance(lexer);
    }

    advance(lexer);
  }

  advance(lexer);
}

// `%a:2, %b =`
static bool is_results(TSLexer *lexer) {
  while (lexer->lookahead == '%') {
    advance(lexer);
    skip_name(lexer);
    skip_blanks(lexer);

    if (lexer->lookahead == ':') {
      advance(lexer);
      skip_blanks(lexer);

      while (is_digit(lexer->lookahead)) {
        advance(lexer);
      }

      skip_blanks(lexer);
    }

    if (lexer->lookahead != ',') {
      return is_equals(lexer);
    }

    advance(lexer);
    skip_blanks(lexer);
  }

  return false;
}

// `^bb0(%a: i32):`
static bool is_label(TSLexer *lexer) {
  advance(lexer);
  skip_name(lexer);
  skip_blanks(lexer);

  if (lexer->lookahead == '(') {
    int depth = 0;

    do {
      if (lexer->lookahead == '"') {
        skip_string(lexer);
        continue;
      }

      depth += lexer->lookahead == '(' ? 1 : lexer->lookahead == ')' ? -1 : 0;
      advance(lexer);
    } while (depth > 0 && !lexer->eof(lexer));

    skip_blanks(lexer);
  }

  return lexer->lookahead == ':';
}

static bool ends_with(const char *name, const char *end) {
  size_t length = strlen(name);
  size_t size = strlen(end);

  return length >= size && strcmp(name + length - size, end) == 0;
}

// `{scf.yield}` is a region, and `{llvm.noalias}` and `{llvm.align = 8}` are attributes.
static bool is_operation(TSLexer *lexer) {
  static const char *names[] = {"call", "call_indirect", "constant", "func", "module", "return", "unrealized_conversion_cast"};
  char name[128];
  unsigned length = 0;
  bool dotted = false;

  while (is_name(lexer->lookahead)) {
    dotted = dotted || lexer->lookahead == '.';

    if (length < sizeof(name) - 1) {
      name[length++] = (char)lexer->lookahead;
    }

    advance(lexer);
  }

  name[length] = 0;

  skip_blanks(lexer);

  if (dotted && lexer->lookahead == '}') {
    return ends_with(name, "return") || ends_with(name, "yield") || ends_with(name, "terminator");
  }

  if (dotted) {
    return lexer->lookahead != ',' && lexer->lookahead != '=';
  }

  // The ones with no dialect in their name
  for (unsigned i = 0; i < sizeof(names) / sizeof(names[0]); i++) {
    if (strcmp(name, names[i]) == 0) {
      return true;
    }
  }

  return false;
}

static bool is_start(TSLexer *lexer) {
  int32_t c = lexer->lookahead;

  if (c == '%') {
    return is_results(lexer);
  }

  if (c == '^') {
    return is_label(lexer);
  }

  if (c == '#' || c == '!') {
    advance(lexer);
    skip_name(lexer);
    skip_blanks(lexer);
    return is_equals(lexer);
  }

  if (c == '"') {
    skip_string(lexer);
    skip_blanks(lexer);
    return lexer->lookahead == '(';
  }

  if (c == '{') {
    advance(lexer);
    return lexer->lookahead == '-';
  }

  return is_letter(c) && is_operation(lexer);
}

// Empty tokens: one between two operations, the second of which starts a line, and one after the `{` of a region.
bool tree_sitter_mlir_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  if (valid[RECOVERY] || (!valid[SEPARATOR] && !valid[REGION_START])) {
    return false;
  }

  lexer->mark_end(lexer);

  bool new_line = skip_blanks(lexer);

  if (valid[REGION_START]) {
    lexer->result_symbol = REGION_START;
    return is_start(lexer);
  }

  lexer->result_symbol = SEPARATOR;
  return new_line && is_start(lexer);
}
