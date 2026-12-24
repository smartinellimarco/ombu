#include <string.h>
#include "tree_sitter/alloc.h"
#include "tree_sitter/array.h"
#include "tree_sitter/parser.h"

enum Token {
  START,
  NEWLINE,
  INDENT,
  DEDENT,
  TEXT_INDENT,
  FIRST_TEXT,
  TEXT,
  FIRST_NESTED_TEXT,
  NESTED_TEXT,
  BLOCK_TEXT,
  PLAIN_TEXT,
  LINE_BREAK,
  HTML_TEXT,
  BRACED,
  NESTED_CODE,
  ARGUMENT,
  VALUE,
  CASE_VALUE,
  ARGUMENTS_OPEN,
  CALL,
  EACH_CALL,
  PATH,
};

// The columns of the blocks that are open
typedef struct {
  Array(uint16_t) columns;
} Scanner;

void *tree_sitter_pug_external_scanner_create(void) { return ts_calloc(1, sizeof(Scanner)); }

void tree_sitter_pug_external_scanner_destroy(void *payload) {
  Scanner *scanner = payload;

  array_delete(&scanner->columns);
  ts_free(scanner);
}

unsigned tree_sitter_pug_external_scanner_serialize(void *payload, char *buffer) {
  Scanner *scanner = payload;
  unsigned size = scanner->columns.size * sizeof(uint16_t);

  if (size == 0 || size > TREE_SITTER_SERIALIZATION_BUFFER_SIZE) {
    return 0;
  }

  memcpy(buffer, scanner->columns.contents, size);

  return size;
}

void tree_sitter_pug_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
  Scanner *scanner = payload;

  array_clear(&scanner->columns);

  if (length > 0) {
    array_grow_by(&scanner->columns, length / sizeof(uint16_t));
    memcpy(scanner->columns.contents, buffer, length);
  }
}

static unsigned column_at(Scanner *scanner, unsigned from_top) {
  unsigned size = scanner->columns.size;

  return size > from_top ? *array_get(&scanner->columns, size - 1 - from_top) : 0;
}

static void advance(TSLexer *lexer) { lexer->advance(lexer, false); }

static void skip(TSLexer *lexer) { lexer->advance(lexer, true); }

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r'; }

static bool is_space(int32_t c) { return is_blank(c) || c == '\n'; }

static bool is_word(int32_t c) {
  return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == '_' || c == '$' || c > 127;
}

static bool at_line_end(TSLexer *lexer) { return lexer->eof(lexer) || lexer->lookahead == '\n'; }

static void skip_spaces(TSLexer *lexer) {
  while (is_space(lexer->lookahead)) {
    skip(lexer);
  }
}

static bool emit(TSLexer *lexer, enum Token token) {
  lexer->result_symbol = token;

  return true;
}

// Text

// `#{`, `!{`, `#[` and `{{ }}`. What it advances is of the text when there is none
static bool opens_interpolation(TSLexer *lexer) {
  int32_t first = lexer->lookahead;

  advance(lexer);

  if (first == '#' || first == '!') {
    return lexer->lookahead == '{' || (first == '#' && lexer->lookahead == '[');
  }

  if (lexer->lookahead != '{') {
    return false;
  }

  while (!at_line_end(lexer)) {
    bool closes = lexer->lookahead == '}';

    advance(lexer);

    if (closes && lexer->lookahead == '}') {
      return true;
    }
  }

  return false;
}

// Up to the end of the line or to an interpolation, and in `#[a b]` up to its `]`
static bool scan_text(TSLexer *lexer, bool any, bool nested) {
  unsigned depth = 0;

  while (!at_line_end(lexer)) {
    int32_t c = lexer->lookahead;

    lexer->mark_end(lexer);

    if (c == '#' || c == '!' || c == '{') {
      if (opens_interpolation(lexer)) {
        return any;
      }
    } else if (c == '\\') {
      advance(lexer);

      if (lexer->lookahead == '#' || lexer->lookahead == '!') {
        advance(lexer);
      }
    } else {
      if (nested && c == ']') {
        if (depth == 0) {
          return any;
        }

        depth--;
      }

      if (nested && c == '[') {
        depth++;
      }

      advance(lexer);
    }

    any = true;
  }

  lexer->mark_end(lexer);

  return any;
}

// A line of a block of text, with no blanks of the block before it
static bool scan_block(Scanner *scanner, TSLexer *lexer, bool plain) {
  unsigned margin = column_at(scanner, 0);
  unsigned outside = column_at(scanner, 1);

  if (lexer->get_column(lexer) == 0) {
    for (unsigned i = 0; i < margin && is_blank(lexer->lookahead); i++) {
      skip(lexer);
    }
  }

  if (at_line_end(lexer)) {
    advance(lexer);
    lexer->mark_end(lexer);

    while (is_space(lexer->lookahead)) {
      advance(lexer);
    }

    if (!lexer->eof(lexer) && lexer->get_column(lexer) > outside) {
      return emit(lexer, LINE_BREAK);
    }

    (void)array_pop(&scanner->columns);

    return emit(lexer, DEDENT);
  }

  if (!plain) {
    return scan_text(lexer, false, false) && emit(lexer, BLOCK_TEXT);
  }

  while (!at_line_end(lexer)) {
    advance(lexer);
  }

  lexer->mark_end(lexer);

  return emit(lexer, PLAIN_TEXT);
}

// JavaScript

typedef struct {
  unsigned depth;
  unsigned ternaries;
  // Whether something has to come after what was read
  bool wants_more;
} Code;

static void skip_string(TSLexer *lexer) {
  int32_t quote = lexer->lookahead;

  advance(lexer);

  while (!lexer->eof(lexer) && lexer->lookahead != quote) {
    if (lexer->lookahead == '\\') {
      advance(lexer);
    }

    advance(lexer);
  }

  advance(lexer);
}

// Whether something has to come after a word
static bool skip_word(TSLexer *lexer) {
  static const char *const words[] = {"async", "await", "delete", "function", "in", "instanceof", "new", "of", "typeof", "void"};
  char word[12] = {0};
  unsigned length = 0;

  while (is_word(lexer->lookahead)) {
    if (length < sizeof(word) - 1) {
      word[length] = (char)lexer->lookahead;
    }

    length++;
    advance(lexer);
  }

  for (unsigned i = 0; length < sizeof(word) && i < sizeof(words) / sizeof(*words); i++) {
    if (strcmp(word, words[i]) == 0) {
      return true;
    }
  }

  return false;
}

static void skip_code(TSLexer *lexer, Code *code) {
  int32_t c = lexer->lookahead;

  if (c == '"' || c == '\'' || c == '`') {
    skip_string(lexer);
    code->wants_more = false;
    return;
  }

  if (is_word(c)) {
    code->wants_more = skip_word(lexer);
    return;
  }

  advance(lexer);

  bool opens = c == '(' || c == '[' || c == '{';
  bool closes = c == ')' || c == ']' || c == '}';

  if (opens) {
    code->depth++;
  }

  if (closes && code->depth > 0) {
    code->depth--;
  }

  if (c == '?' && code->depth == 0 && lexer->lookahead != '.' && lexer->lookahead != '?') {
    code->ternaries++;
  }

  if (c == ':' && code->depth == 0 && code->ternaries > 0) {
    code->ternaries--;
  }

  code->wants_more = !closes;
}

static bool is_sign(int32_t c) { return c > ' ' && c < 127 && !is_word(c) && !strchr("\"'`@#\\:", (char)c); }

// After a blank `a(b=c + d e=f)` goes on in a sign, or when what comes before wants more
static bool value_goes_on(TSLexer *lexer, Code *code) {
  if (code->wants_more || code->ternaries > 0) {
    return true;
  }

  if (lexer->lookahead != '.') {
    return is_sign(lexer->lookahead);
  }

  advance(lexer);

  // `a=b ...c`
  return lexer->lookahead != '.';
}

static bool code_ends(TSLexer *lexer, enum Token token, Code *code) {
  int32_t c = lexer->lookahead;

  if (lexer->eof(lexer)) {
    return true;
  }

  if (c == '\n' && token != ARGUMENT && token != VALUE) {
    return true;
  }

  if (code->depth > 0) {
    return false;
  }

  switch (token) {
    case BRACED:
      return c == '}';
    case NESTED_CODE:
      return c == ']';
    case CASE_VALUE:
      return c == ':' && code->ternaries == 0;
    default:
      return c == ',' || c == ')';
  }
}

static bool scan_code(TSLexer *lexer, enum Token token) {
  Code code = {0};
  bool any = false;

  skip_spaces(lexer);

  bool is_string = token == VALUE && (lexer->lookahead == '"' || lexer->lookahead == '\'');
  unsigned pieces = 0;

  while (!code_ends(lexer, token, &code)) {
    if (!is_space(lexer->lookahead)) {
      skip_code(lexer, &code);
      lexer->mark_end(lexer);
      any = true;
      pieces++;
      continue;
    }

    while (is_space(lexer->lookahead) && !code_ends(lexer, token, &code)) {
      advance(lexer);
    }

    if (token == VALUE && code.depth == 0 && !value_goes_on(lexer, &code)) {
      break;
    }
  }

  // A string alone is a token of the grammar
  if (is_string && pieces == 1) {
    return false;
  }

  return any && emit(lexer, token);
}

// `(a, b)`, that is of a mixin, and not `(a=b)`, that is of its tag
static bool scan_arguments_open(TSLexer *lexer) {
  advance(lexer);
  lexer->mark_end(lexer);

  while (is_space(lexer->lookahead)) {
    advance(lexer);
  }

  bool named = false;

  while (is_word(lexer->lookahead) || lexer->lookahead == '-') {
    advance(lexer);
    named = true;
  }

  while (lexer->lookahead == ' ') {
    advance(lexer);
  }

  return !(named && lexer->lookahead == '=') && emit(lexer, ARGUMENTS_OPEN);
}

// What a mustache has: `a "b" (c d) e=../f`

typedef struct {
  // Whether JavaScript has no such thing
  bool calls;
  bool fails;
} Call;

static bool is_path(int32_t c) { return is_word(c) || (c < 127 && c > 0 && strchr("./@-", (char)c)); }

static void skip_blanks(TSLexer *lexer) {
  while (is_blank(lexer->lookahead)) {
    advance(lexer);
  }
}

// `a.b`, `../a`, `@a`, `.`, `a.[0].b`
static void skip_path(TSLexer *lexer, Call *call) {
  int32_t before = 0;

  if (strchr(".@", (char)lexer->lookahead)) {
    call->calls = true;
  }

  while (is_path(lexer->lookahead) || (lexer->lookahead == '[' && before == '.')) {
    before = lexer->lookahead;

    if (before == '[') {
      while (!at_line_end(lexer) && lexer->lookahead != ']') {
        advance(lexer);
      }

      call->calls = true;
    }

    if (is_word(before)) {
      call->fails = call->fails || skip_word(lexer);
    } else {
      advance(lexer);
    }
  }
}

static void skip_arguments(TSLexer *lexer, Call *call);

static void skip_argument(TSLexer *lexer, Call *call) {
  int32_t c = lexer->lookahead;

  if (c == '"' || c == '\'') {
    skip_string(lexer);
  } else if (c == '(') {
    advance(lexer);
    skip_arguments(lexer, call);
    call->fails = call->fails || lexer->lookahead != ')';
    advance(lexer);
  } else if (is_word(c) || c == '.' || c == '@') {
    skip_path(lexer, call);
  } else {
    call->fails = true;
  }
}

static void skip_arguments(TSLexer *lexer, Call *call) {
  unsigned count = 0;

  skip_blanks(lexer);

  while (!call->fails && !at_line_end(lexer) && lexer->lookahead != ')') {
    skip_argument(lexer, call);

    if (lexer->lookahead == '=' && count > 0) {
      advance(lexer);
      skip_argument(lexer, call);
    }

    count++;
    lexer->mark_end(lexer);
    call->fails = call->fails || !(is_space(lexer->lookahead) || lexer->eof(lexer) || lexer->lookahead == ')');
    skip_blanks(lexer);
  }

  call->calls = call->calls || count > 1;
  call->fails = call->fails || count == 0;
}

static bool scan_call(TSLexer *lexer, enum Token token) {
  Call call = {0};

  while (is_blank(lexer->lookahead)) {
    skip(lexer);
  }

  if (token == PATH) {
    skip_path(lexer, &call);
    lexer->mark_end(lexer);
  } else {
    skip_arguments(lexer, &call);
    call.fails = call.fails || !at_line_end(lexer);
  }

  return !call.fails && (call.calls || token == EACH_CALL) && emit(lexer, token);
}

// Lines

static bool scan_line_end(Scanner *scanner, TSLexer *lexer, const bool *valid) {
  while (is_space(lexer->lookahead)) {
    skip(lexer);
  }

  if (!lexer->eof(lexer) && lexer->get_column(lexer) > column_at(scanner, 0) && (valid[INDENT] || valid[TEXT_INDENT])) {
    array_push(&scanner->columns, lexer->get_column(lexer));
    lexer->mark_end(lexer);

    return emit(lexer, valid[TEXT_INDENT] ? TEXT_INDENT : INDENT);
  }

  return valid[NEWLINE] && emit(lexer, NEWLINE);
}

static bool scan_line_start(Scanner *scanner, TSLexer *lexer, const bool *valid) {
  lexer->mark_end(lexer);
  skip_spaces(lexer);

  unsigned column = lexer->eof(lexer) ? 0 : lexer->get_column(lexer);

  if (valid[DEDENT] && scanner->columns.size > 1 && (lexer->eof(lexer) || column < column_at(scanner, 0))) {
    if (column > column_at(scanner, 1)) {
      *array_back(&scanner->columns) = column;
    } else {
      (void)array_pop(&scanner->columns);

      return emit(lexer, DEDENT);
    }
  }

  return valid[HTML_TEXT] && lexer->lookahead == '<' && scan_text(lexer, false, false) && emit(lexer, HTML_TEXT);
}

static bool scan_recovering(Scanner *scanner, TSLexer *lexer) {
  if (lexer->get_column(lexer) == 0) {
    static const bool only_dedent[PATH + 1] = {[DEDENT] = true};

    return scan_line_start(scanner, lexer, only_dedent);
  }

  if (lexer->lookahead != '\n') {
    return false;
  }

  advance(lexer);
  lexer->mark_end(lexer);

  return emit(lexer, NEWLINE);
}

bool tree_sitter_pug_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  Scanner *scanner = payload;

  if (valid[PLAIN_TEXT] && valid[BRACED]) {
    return scan_recovering(scanner, lexer);
  }

  if (valid[START] && scanner->columns.size == 0) {
    lexer->mark_end(lexer);
    skip_spaces(lexer);
    array_push(&scanner->columns, lexer->eof(lexer) ? 0 : lexer->get_column(lexer));

    return emit(lexer, START);
  }

  if (valid[BLOCK_TEXT] || valid[PLAIN_TEXT]) {
    return scan_block(scanner, lexer, valid[PLAIN_TEXT]);
  }

  if (valid[CALL] || valid[EACH_CALL]) {
    return scan_call(lexer, valid[CALL] ? CALL : EACH_CALL);
  }

  if (valid[PATH]) {
    skip_spaces(lexer);

    if (lexer->lookahead == '.' || lexer->lookahead == '@') {
      return scan_call(lexer, PATH);
    }
  }

  for (enum Token token = BRACED; token <= CASE_VALUE; token++) {
    if (valid[token]) {
      return scan_code(lexer, token);
    }
  }

  if (valid[ARGUMENTS_OPEN] && lexer->lookahead == '(') {
    return scan_arguments_open(lexer);
  }

  bool nested = valid[FIRST_NESTED_TEXT] || valid[NESTED_TEXT];
  bool any = false;

  if ((valid[FIRST_TEXT] || valid[FIRST_NESTED_TEXT]) && is_blank(lexer->lookahead)) {
    skip(lexer);

    while (is_blank(lexer->lookahead)) {
      advance(lexer);
      any = true;
    }

    if (!at_line_end(lexer)) {
      return scan_text(lexer, any, nested) && emit(lexer, nested ? FIRST_NESTED_TEXT : FIRST_TEXT);
    }
  }

  if (valid[NEWLINE] || valid[INDENT] || valid[TEXT_INDENT]) {
    lexer->mark_end(lexer);

    while (is_blank(lexer->lookahead)) {
      advance(lexer);
      any = true;
    }

    if (at_line_end(lexer)) {
      return scan_line_end(scanner, lexer, valid);
    }
  }

  if ((valid[TEXT] || valid[NESTED_TEXT]) && !at_line_end(lexer)) {
    return scan_text(lexer, any, nested) && emit(lexer, nested ? NESTED_TEXT : TEXT);
  }

  return (valid[DEDENT] || valid[HTML_TEXT]) && scan_line_start(scanner, lexer, valid);
}
