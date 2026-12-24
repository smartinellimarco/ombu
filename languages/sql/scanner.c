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
  REMARK,
  PROMPT,
  OPTION,
};

#define TAG_SIZE 64
#define WORD_SIZE 12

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
  "open", "raiserror", "restore", "return", "rollback", "select", "set", "spool", "throw", "truncate", "update",
  "whenever", "while",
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

// The ones that say when a trigger runs or what is granted too, `AFTER INSERT OR UPDATE ON a`
static const char *const ACTIONS[] = {"delete", "insert", "update"};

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

// `$$`, `//` and `~` end what has a `;` inside, as `DELIMITER` tells MySQL
static bool scan_delimiter(TSLexer *lexer) {
  int32_t first = lexer->lookahead;

  advance(lexer);

  if (first != '~') {
    if (lexer->lookahead != first) {
      return false;
    }

    advance(lexer);
  }

  lexer->mark_end(lexer);

  return is_alone(lexer);
}

// `REM a b` and `PROMPT a b` of SQL*Plus, whose texts go up to the end of the line. It is after the word.
static bool scan_line(TSLexer *lexer, const char *word) {
  bool is_remark = !strcmp(word, "rem") || !strcmp(word, "remark");

  if ((!is_remark && strcmp(word, "prompt")) || !(iswspace(lexer->lookahead) || lexer->eof(lexer))) {
    return false;
  }

  while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
    advance(lexer);
  }

  lexer->mark_end(lexer);
  lexer->result_symbol = is_remark ? REMARK : PROMPT;

  return true;
}

static void read_word(TSLexer *lexer, char *word, unsigned length) {
  while (is_word(lexer->lookahead)) {
    if (length < WORD_SIZE - 1) {
      word[length++] = (char)towlower(lexer->lookahead);
    }

    advance(lexer);
  }

  word[length] = 0;
}

// `IF(a, b, c)`, and not the `IF(a)` of a statement
static bool is_function(TSLexer *lexer) {
  int depth = 0;

  while (!lexer->eof(lexer)) {
    if (lexer->lookahead == ',' && depth == 1) {
      return true;
    }

    if (lexer->lookahead == '(') {
      depth++;
    } else if (lexer->lookahead == ')') {
      depth--;
    }

    if (depth == 0) {
      return false;
    }

    advance(lexer);
  }

  return false;
}

static void read_next_word(TSLexer *lexer, char *word) {
  while (iswspace(lexer->lookahead)) {
    advance(lexer);
  }

  read_word(lexer, word, 0);
}

// `OPTION (a)`, and not a column that is called `option`. It is after the `OPTION`.
static bool scan_option(TSLexer *lexer) {
  lexer->mark_end(lexer);
  lexer->result_symbol = OPTION;

  while (iswspace(lexer->lookahead)) {
    advance(lexer);
  }

  return lexer->lookahead == '(';
}

// `FETCH NEXT FROM a`, of a cursor, and not the `FETCH NEXT 5 ROWS ONLY` of a query. It is after the `FETCH`.
static bool is_of_cursor(TSLexer *lexer) {
  char word[WORD_SIZE];

  read_next_word(lexer, word);
  read_next_word(lexer, word);

  return !strcmp(word, "from");
}

// `INSERT INTO a`, and not the `INSERT ON a` of a trigger. It is after the `INSERT`.
static bool is_statement(TSLexer *lexer) {
  char word[WORD_SIZE];

  while (iswspace(lexer->lookahead)) {
    advance(lexer);
  }

  if (lexer->lookahead == ',' || lexer->lookahead == ';' || lexer->lookahead == '(' || lexer->eof(lexer)) {
    return false;
  }

  read_word(lexer, word, 0);

  return strcmp(word, "on") && strcmp(word, "or") && strcmp(word, "of") && strcmp(word, "to") &&
         strcmp(word, "as") && strcmp(word, "not") && strcmp(word, "using") && strcmp(word, "with");
}

// The end of a statement with no `;`. A string that is the next thing is read here too, as there is no
// way back to it.
static bool scan_end(TSLexer *lexer, const bool *valid, Tag *tag) {
  bool is_new_line = false;
  bool has_comment = false;
  char word[WORD_SIZE];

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

  // The `)` is of the actions of a rule
  if (lexer->eof(lexer) || lexer->lookahead == ')') {
    return true;
  }

  if (!has_comment && valid[STRING] && lexer->lookahead == '\'') {
    return scan_string(lexer, 0);
  }

  // `\g` and `\gset`, of psql, run what is before them
  if (lexer->lookahead == '\\') {
    advance(lexer);
    return lexer->lookahead == 'g';
  }

  if (!has_comment && lexer->lookahead == '~') {
    return scan_delimiter(lexer);
  }

  if (!has_comment && lexer->lookahead == '$') {
    return valid[DOLLAR_START] ? scan_dollar_start(lexer, tag) : scan_delimiter(lexer);
  }

  bool is_line_start = lexer->get_column(lexer) == 0;

  read_word(lexer, word, 0);

  if (is_line_start && !has_comment && scan_line(lexer, word)) {
    return true;
  }

  if (!has_comment && valid[STRING] && strlen(word) == 1 && is_string_prefix(word[0]) &&
      (lexer->lookahead == '\'' || lexer->lookahead == '&')) {
    return scan_string(lexer, word[0]);
  }

  if (IS_ONE_OF(word, CLOSERS)) {
    return true;
  }

  if (!has_comment && valid[OPTION] && !strcmp(word, "option")) {
    return scan_option(lexer);
  }

  if (!strcmp(word, "if") && lexer->lookahead == '(' && is_function(lexer)) {
    return false;
  }

  if (!is_new_line) {
    return false;
  }

  return IS_ONE_OF(word, STARTS_OF_BOTH) || (valid[END_OF_QUERY] && IS_ONE_OF(word, STARTS_OF_QUERY)) ||
         (!strcmp(word, "fetch") && is_of_cursor(lexer)) || (IS_ONE_OF(word, ACTIONS) && is_statement(lexer));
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

  // A command of psql, as `BEGIN \bind`, ends it too, but `\;` is a `;`
  if (valid[END_OF_TEXT] && (lexer->eof(lexer) || lexer->lookahead == '\\')) {
    lexer->mark_end(lexer);
    lexer->result_symbol = END_OF_TEXT;
    advance(lexer);
    return lexer->lookahead != ';';
  }

  if (valid[DOLLAR_START] && lexer->lookahead == '$') {
    return scan_dollar_start(lexer, payload);
  }

  if (is_word(lexer->lookahead)) {
    bool is_line_start = lexer->get_column(lexer) == 0;
    int32_t first = lexer->lookahead;
    char word[WORD_SIZE] = {(char)towlower(first)};

    advance(lexer);

    if (valid[STRING] && is_string_prefix(first) && (lexer->lookahead == '\'' || lexer->lookahead == '&')) {
      return scan_string(lexer, first);
    }

    read_word(lexer, word, 1);

    return is_line_start && scan_line(lexer, word);
  }

  if (!valid[STRING]) {
    return false;
  }

  return lexer->lookahead == '\'' && scan_string(lexer, 0);
}
