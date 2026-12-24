#include "tree_sitter/alloc.h"
#include "tree_sitter/parser.h"
#include <string.h>
#include <wctype.h>

enum Token {
  END_OF_QUERY,
  END_OF_DEFINITION,
  STRING,
  DOLLAR_START,
  DOLLAR_CONTENT,
  DOLLAR_END,
  COPY_DATA,
  RECOVERING,
  END_OF_TEXT,
};

#define TAG_SIZE 64

// The name between the `$` of a string in dollars
typedef struct {
  char text[TAG_SIZE];
  uint8_t length;
} Tag;

void *tree_sitter_sql_external_scanner_create(void) { return ts_calloc(1, sizeof(Tag)); }

void tree_sitter_sql_external_scanner_destroy(void *payload) { ts_free(payload); }

unsigned tree_sitter_sql_external_scanner_serialize(void *payload, char *buffer) {
  Tag *tag = payload;

  memcpy(buffer, tag->text, tag->length);

  return tag->length;
}

void tree_sitter_sql_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
  Tag *tag = payload;

  tag->length = (uint8_t)length;

  if (length > 0) {
    memcpy(tag->text, buffer, length);
  }
}

static void advance(TSLexer *lexer) { lexer->advance(lexer, false); }

static bool is_word(int32_t c) { return iswalnum(c) || c == '_'; }

// The words that start a statement where the one above has no `;`, as Transact-SQL is written. The ones
// that a definition has inside aren't its end.
static const char *const STARTS_OF_BOTH[] = {
  "alter", "create", "declare", "drop", "exec", "go", "grant", "print", "revoke", "use",
};

static const char *const STARTS_OF_QUERY[] = {
  "backup", "begin", "close", "commit", "dbcc", "deallocate", "delete", "execute", "if", "insert", "merge",
  "open", "raiserror", "restore", "return", "rollback", "select", "set", "throw", "truncate", "update", "while",
};

static bool is_one_of(const char *word, const char *const *words, size_t count) {
  for (size_t i = 0; i < count; i++) {
    if (!strcmp(word, words[i])) {
      return true;
    }
  }

  return false;
}

#define IS_ONE_OF(word, words) is_one_of(word, words, sizeof(words) / sizeof(words[0]))

// The words that close what a statement is in
static const char *const CLOSERS[] = {"else", "elseif", "elsif", "end", "exception", "until"};

// False when it's an operator
static bool skip_comment(TSLexer *lexer) {
  int32_t first = lexer->lookahead;
  bool is_star = false;

  advance(lexer);

  if (first == '-' && lexer->lookahead == '-') {
    while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
      advance(lexer);
    }

    return true;
  }

  if (first != '/' || lexer->lookahead != '*') {
    return false;
  }

  advance(lexer);

  while (!lexer->eof(lexer) && !(is_star && lexer->lookahead == '/')) {
    is_star = lexer->lookahead == '*';
    advance(lexer);
  }

  advance(lexer);

  return true;
}

// A `/` alone in its line runs what is above, in Oracle
static bool is_alone(TSLexer *lexer) {
  while (lexer->lookahead == ' ' || lexer->lookahead == '\t' || lexer->lookahead == '\r') {
    advance(lexer);
  }

  return lexer->lookahead == '\n' || lexer->eof(lexer);
}

// To some dialects `\'` is a quote of the text, and to the others `'C:\'` is a whole string. It ends the
// string if what is left of the line has its quotes in pairs.
static bool is_escaped_quote(TSLexer *lexer) {
  bool is_odd = false;

  if (is_word(lexer->lookahead) || lexer->lookahead == '\'') {
    return true;
  }

  while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
    is_odd = is_odd != (lexer->lookahead == '\'');
    advance(lexer);
  }

  return is_odd;
}

// `q'[it's]'`, of Oracle
static bool scan_quoted_string(TSLexer *lexer) {
  int32_t end = lexer->lookahead;
  bool is_end = false;

  switch (end) {
    case '[': end = ']'; break;
    case '(': end = ')'; break;
    case '{': end = '}'; break;
    case '<': end = '>'; break;
  }

  advance(lexer);

  while (!lexer->eof(lexer) && !(is_end && lexer->lookahead == '\'')) {
    is_end = lexer->lookahead == end;
    advance(lexer);
  }

  advance(lexer);
  lexer->mark_end(lexer);

  return true;
}

static bool is_string_prefix(int32_t c) { return c < 128 && c > 0 && strchr("eEnNbBxXrRuUqQ", c); }

// From its first quote. The letter before it, as in `E'a'`, is the prefix.
static bool scan_string(TSLexer *lexer, int32_t prefix) {
  prefix = towlower(prefix);
  lexer->result_symbol = STRING;

  if (prefix == 'u' && lexer->lookahead == '&') {
    advance(lexer);
  }

  if (lexer->lookahead != '\'') {
    return false;
  }

  advance(lexer);

  if (prefix == 'q') {
    return scan_quoted_string(lexer);
  }

  while (!lexer->eof(lexer)) {
    if (lexer->lookahead == '\\') {
      advance(lexer);

      if (lexer->lookahead != '\'') {
        if (lexer->lookahead == '\\') {
          advance(lexer);
        }

        continue;
      }

      advance(lexer);
      lexer->mark_end(lexer);

      if (prefix != 'e' && !is_escaped_quote(lexer)) {
        return true;
      }
    } else if (lexer->lookahead == '\'') {
      advance(lexer);

      if (lexer->lookahead != '\'') {
        lexer->mark_end(lexer);
        return true;
      }

      advance(lexer);
    } else {
      advance(lexer);
    }
  }

  return false;
}

static bool scan_dollar_start(TSLexer *lexer, Tag *tag) {
  uint8_t length = 0;
  char text[TAG_SIZE];

  advance(lexer);

  while (is_word(lexer->lookahead) && lexer->lookahead < 128 && length < TAG_SIZE) {
    if (length == 0 && iswdigit(lexer->lookahead)) {
      return false;
    }

    text[length++] = (char)lexer->lookahead;
    advance(lexer);
  }

  if (lexer->lookahead != '$') {
    return false;
  }

  advance(lexer);
  lexer->mark_end(lexer);
  memcpy(tag->text, text, length);
  tag->length = length;
  lexer->result_symbol = DOLLAR_START;

  return true;
}

// `$$` and `//` end what has a `;` inside, as `DELIMITER` tells MySQL
static bool scan_delimiter(TSLexer *lexer) {
  int32_t first = lexer->lookahead;

  advance(lexer);

  if (lexer->lookahead != first) {
    return false;
  }

  advance(lexer);
  lexer->mark_end(lexer);

  return is_alone(lexer);
}

// The end of a statement with no `;`. A string that is the next thing is read here too, as there is no
// way back to it.
static bool scan_end(TSLexer *lexer, const bool *valid, Tag *tag) {
  bool is_new_line = false;
  bool has_comment = false;
  char word[12];
  unsigned length = 0;

  lexer->result_symbol = valid[END_OF_QUERY] ? END_OF_QUERY : END_OF_DEFINITION;
  lexer->mark_end(lexer);

  for (;;) {
    while (iswspace(lexer->lookahead)) {
      is_new_line = is_new_line || lexer->lookahead == '\n';
      lexer->advance(lexer, !has_comment);
    }

    if (lexer->lookahead != '-' && lexer->lookahead != '/') {
      break;
    }

    if (!skip_comment(lexer)) {
      if (lexer->lookahead == '/' && !has_comment) {
        advance(lexer);
        lexer->mark_end(lexer);
        return is_alone(lexer);
      }

      return is_new_line && is_alone(lexer);
    }

    has_comment = true;
  }

  if (lexer->eof(lexer)) {
    return true;
  }

  if (!has_comment && valid[STRING] && lexer->lookahead == '\'') {
    return scan_string(lexer, 0);
  }

  if (!has_comment && lexer->lookahead == '$') {
    return valid[DOLLAR_START] ? scan_dollar_start(lexer, tag) : scan_delimiter(lexer);
  }

  while (is_word(lexer->lookahead)) {
    if (length < sizeof(word) - 1) {
      word[length++] = (char)towlower(lexer->lookahead);
    }

    advance(lexer);
  }

  word[length] = 0;

  if (!has_comment && valid[STRING] && length == 1 && is_string_prefix(word[0]) &&
      (lexer->lookahead == '\'' || lexer->lookahead == '&')) {
    return scan_string(lexer, word[0]);
  }

  if (IS_ONE_OF(word, CLOSERS)) {
    return true;
  }

  // The function, and not the statement
  if (!strcmp(word, "if") && lexer->lookahead == '(') {
    return false;
  }

  return is_new_line && (IS_ONE_OF(word, STARTS_OF_BOTH) ||
                         (valid[END_OF_QUERY] && IS_ONE_OF(word, STARTS_OF_QUERY)));
}

static bool scan_dollar_tag(TSLexer *lexer, const Tag *tag) {
  if (lexer->lookahead != '$') {
    return false;
  }

  advance(lexer);

  for (uint8_t i = 0; i < tag->length; i++) {
    if (lexer->lookahead != tag->text[i]) {
      return false;
    }

    advance(lexer);
  }

  return lexer->lookahead == '$';
}

static bool scan_dollar(TSLexer *lexer, const bool *valid, const Tag *tag) {
  bool has_content = false;

  if (valid[DOLLAR_END] && !valid[DOLLAR_CONTENT]) {
    lexer->result_symbol = DOLLAR_END;

    if (!scan_dollar_tag(lexer, tag)) {
      return false;
    }

    advance(lexer);
    lexer->mark_end(lexer);

    return true;
  }

  lexer->result_symbol = DOLLAR_CONTENT;

  while (!lexer->eof(lexer)) {
    lexer->mark_end(lexer);

    if (lexer->lookahead == '$') {
      if (scan_dollar_tag(lexer, tag)) {
        if (has_content) {
          return true;
        }

        advance(lexer);
        lexer->mark_end(lexer);
        lexer->result_symbol = DOLLAR_END;

        return true;
      }
    } else {
      advance(lexer);
    }

    has_content = true;
  }

  lexer->mark_end(lexer);

  return has_content;
}

// The rows that a dump has below `COPY … FROM stdin;`, up to `\.`
static bool scan_copy_data(TSLexer *lexer) {
  lexer->result_symbol = COPY_DATA;

  while (!lexer->eof(lexer)) {
    bool is_line_start = lexer->lookahead == '\n';

    advance(lexer);

    if (is_line_start && lexer->lookahead == '\\') {
      lexer->mark_end(lexer);
      advance(lexer);

      if (lexer->lookahead == '.') {
        return true;
      }
    }
  }

  return false;
}

bool tree_sitter_sql_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  if (valid[RECOVERING]) {
    return false;
  }

  if (valid[DOLLAR_CONTENT] || valid[DOLLAR_END]) {
    return scan_dollar(lexer, valid, payload);
  }

  if (valid[COPY_DATA]) {
    return scan_copy_data(lexer);
  }

  if (valid[END_OF_QUERY] || valid[END_OF_DEFINITION]) {
    return scan_end(lexer, valid, payload);
  }

  while (iswspace(lexer->lookahead)) {
    lexer->advance(lexer, true);
  }

  if (valid[END_OF_TEXT] && lexer->eof(lexer)) {
    lexer->mark_end(lexer);
    lexer->result_symbol = END_OF_TEXT;
    return true;
  }

  if (valid[DOLLAR_START] && lexer->lookahead == '$') {
    return scan_dollar_start(lexer, payload);
  }

  if (!valid[STRING]) {
    return false;
  }

  if (is_string_prefix(lexer->lookahead)) {
    int32_t prefix = lexer->lookahead;

    advance(lexer);

    return scan_string(lexer, prefix);
  }

  return lexer->lookahead == '\'' && scan_string(lexer, 0);
}
