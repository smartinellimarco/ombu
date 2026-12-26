#include "tree_sitter/alloc.h"
#include "tree_sitter/parser.h"
#include <string.h>

enum Token {
  CONCAT,
  REGEX_CONCAT,
  ARITHMETIC_CONCAT,
  ASSIGNED,
  DECLARED,
  ENTRY_OPEN,
  FILE_DESCRIPTOR,
  DOLLAR,
  STRING_DOLLAR,
  BACKTICK_OPEN,
  BACKTICK_CLOSE,
  ARITHMETIC_OPEN,
  COMMAND_ARITHMETIC_OPEN,
  HEREDOC_ARROW,
  HEREDOC_ARROW_DASH,
  HEREDOC_START,
  HEREDOC_BODY_START,
  HEREDOC_TEXT,
  HEREDOC_END,
  HEREDOC_END_WITH_TABS,
  NEWLINE,
  CONTINUED_END,
  RECOVERING,
  DIALECT,
};

enum { MAX_HEREDOCS = 8, MAX_NAME = 100 };

// What closes it, and how its lines are read. One of a `$(…)` in the lines of another is a level further in.
typedef struct {
  bool is_raw;
  bool has_tabs;
  uint8_t level;
  uint8_t length;
  char name[MAX_NAME];
} Heredoc;

// The heredocs whose lines are still to end, the first one first. `open` is how many are in theirs, one in another.
typedef struct {
  bool in_backticks;
  bool has_tabs;
  // The `{` of a word of zsh that its `}` is still to close
  uint8_t braces;
  uint8_t open;
  uint8_t count;
  Heredoc heredocs[MAX_HEREDOCS];
} Scanner;

// What another shell reads besides, each in its scanner: what goes on with a word, what is right here, and what is
// after the blanks. The last two say whether what is there is theirs, found or not.
static bool goes_on_in_dialect(Scanner *scanner, TSLexer *lexer, int32_t c);
static bool is_of_dialect(Scanner *scanner, TSLexer *lexer, const bool *valid, bool *is_found);
static bool is_next_of_dialect(Scanner *scanner, TSLexer *lexer, const bool *valid, bool *is_found);

static void next(TSLexer *lexer) { lexer->advance(lexer, false); }

static void skip(TSLexer *lexer) { lexer->advance(lexer, true); }

static bool found(TSLexer *lexer, enum Token token) {
  lexer->result_symbol = token;

  return true;
}

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r' || c == '\n'; }

static bool is_digit(int32_t c) { return c >= '0' && c <= '9'; }

static bool is_letter(int32_t c) { return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c == '_'; }

static bool is_in(int32_t c, const char *signs) { return c > 0 && c < 128 && strchr(signs, c) != NULL; }

static bool is_line_end(TSLexer *lexer) { return is_in(lexer->lookahead, "\r\n"); }

// The one line end that a `\` takes.
static void line_end(TSLexer *lexer) {
  if (lexer->lookahead == '\r') {
    skip(lexer);
  }

  if (lexer->lookahead == '\n') {
    skip(lexer);
  }
}

// `<(` and `>(` go on with a word, and a `<` or a `>` alone ends it. `is_continued` is whether a `\` took a line end.
static bool goes_on(Scanner *scanner, TSLexer *lexer, bool *is_continued) {
  int32_t c = lexer->lookahead;

  if (lexer->eof(lexer) || is_blank(c) || is_in(c, "|&;") || (c == '`' && scanner->in_backticks)) {
    return false;
  }

  if (is_in(c, "()}")) {
    return goes_on_in_dialect(scanner, lexer, c);
  }

  if (c == '<' || c == '>') {
    next(lexer);

    return lexer->lookahead == '(' || goes_on_in_dialect(scanner, lexer, c);
  }

  if (c == '\\') {
    next(lexer);

    if (!is_line_end(lexer)) {
      return true;
    }

    line_end(lexer);
    *is_continued = true;

    return goes_on(scanner, lexer, is_continued);
  }

  return true;
}

// What is after a quote, with the one that closes it.
static void quoted(TSLexer *lexer, int32_t quote) {
  while (!lexer->eof(lexer) && lexer->lookahead != quote) {
    if (lexer->lookahead == '\\' && quote == '"') {
      next(lexer);
    }

    next(lexer);
  }

  next(lexer);
}

// From after an opening bracket to after the one that closes it.
static bool balanced(TSLexer *lexer, int32_t open, int32_t close) {
  int depth = 1;

  while (!lexer->eof(lexer) && depth > 0) {
    int32_t c = lexer->lookahead;

    next(lexer);

    if (c == '\\') {
      next(lexer);
    } else if (c == '\'' || c == '"') {
      quoted(lexer, c);
    } else if (c == open) {
      depth++;
    } else if (c == close) {
      depth--;
    }
  }

  return depth == 0;
}

// `=` and `+=`
static bool is_assignment(TSLexer *lexer) {
  if (lexer->lookahead == '+') {
    next(lexer);
  }

  return lexer->lookahead == '=';
}

// `a=`, `a+=` and `a[b]=` at the start of a command. In a `declare`, the names alone too.
static bool name(TSLexer *lexer, const bool *valid) {
  while (is_letter(lexer->lookahead) || is_digit(lexer->lookahead)) {
    next(lexer);
  }

  lexer->mark_end(lexer);

  int32_t c = lexer->lookahead;

  if (valid[DECLARED] && (lexer->eof(lexer) || is_blank(c) || is_in(c, ";&|)<>`"))) {
    return found(lexer, DECLARED);
  }

  if (!valid[ASSIGNED]) {
    return false;
  }

  if (c == '[') {
    next(lexer);

    if (!balanced(lexer, '[', ']')) {
      return false;
    }
  }

  return is_assignment(lexer) && found(lexer, ASSIGNED);
}

// `2>` and `{file}>`
static bool descriptor(TSLexer *lexer) {
  if (lexer->lookahead == '{') {
    next(lexer);

    while (is_letter(lexer->lookahead) || is_digit(lexer->lookahead)) {
      next(lexer);
    }

    if (lexer->lookahead != '}') {
      return false;
    }

    next(lexer);
  } else {
    while (is_digit(lexer->lookahead)) {
      next(lexer);
    }
  }

  lexer->mark_end(lexer);

  return is_in(lexer->lookahead, "<>") && found(lexer, FILE_DESCRIPTOR);
}

// `((` opens arithmetic when a `))` closes it. When not, there is a subshell inside of another.
static bool arithmetic(TSLexer *lexer, enum Token token) {
  if (lexer->lookahead != '(') {
    return false;
  }

  next(lexer);

  if (lexer->lookahead != '(') {
    return false;
  }

  next(lexer);
  lexer->mark_end(lexer);

  return (!balanced(lexer, '(', ')') || lexer->lookahead == ')') && found(lexer, token);
}

// A `$` that expands nothing is a letter more.
static bool dollar(TSLexer *lexer, const bool *valid) {
  next(lexer);
  lexer->mark_end(lexer);

  int32_t c = lexer->lookahead;
  bool is_quote = c == '"' || c == '\'';

  if (valid[ARITHMETIC_OPEN] && c == '(') {
    return arithmetic(lexer, ARITHMETIC_OPEN);
  }

  if (is_letter(c) || is_digit(c) || is_in(c, "{([*@#?-$!") || (is_quote && !valid[STRING_DOLLAR])) {
    return false;
  }

  return (valid[DOLLAR] || valid[STRING_DOLLAR]) && found(lexer, valid[STRING_DOLLAR] ? STRING_DOLLAR : DOLLAR);
}

// After a `<`
static bool arrow(Scanner *scanner, TSLexer *lexer) {
  if (lexer->lookahead != '<') {
    return false;
  }

  next(lexer);

  if (lexer->lookahead == '<') {
    return false;
  }

  scanner->has_tabs = lexer->lookahead == '-';

  if (scanner->has_tabs) {
    next(lexer);
  }

  lexer->mark_end(lexer);

  return found(lexer, scanner->has_tabs ? HEREDOC_ARROW_DASH : HEREDOC_ARROW);
}

// The first one of a level.
static Heredoc *heredoc_of(Scanner *scanner, int level) {
  for (int i = 0; i < scanner->count; i++) {
    if (scanner->heredocs[i].level == level) {
      return &scanner->heredocs[i];
    }
  }

  return NULL;
}

// The one whose lines begin at the next line end.
static Heredoc *waiting(Scanner *scanner) { return heredoc_of(scanner, scanner->open); }

// EOF, 'EOF', "EOF" and \EOF. With any quote its lines have no expansions.
static bool heredoc_start(Scanner *scanner, TSLexer *lexer) {
  if (scanner->count == MAX_HEREDOCS) {
    return false;
  }

  Heredoc *heredoc = &scanner->heredocs[scanner->count];
  int32_t quote = 0;

  memset(heredoc, 0, sizeof(Heredoc));
  heredoc->has_tabs = scanner->has_tabs;
  heredoc->level = scanner->open;

  while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
    int32_t c = lexer->lookahead;

    if (!quote && (is_blank(c) || is_in(c, "|&;()<>`"))) {
      break;
    }

    next(lexer);

    if (c == quote) {
      quote = 0;
    } else if (!quote && (c == '\'' || c == '"')) {
      quote = c;
      heredoc->is_raw = true;
    } else if (!quote && c == '\\') {
      heredoc->is_raw = true;
    } else if (heredoc->length < MAX_NAME) {
      heredoc->name[heredoc->length++] = (char)c;
    }
  }

  if (heredoc->length == 0) {
    return false;
  }

  scanner->count++;
  lexer->mark_end(lexer);

  return found(lexer, HEREDOC_START);
}

// Whether the line is the one that closes it. It goes over what it reads.
static bool closes(Heredoc *heredoc, TSLexer *lexer) {
  while (heredoc->has_tabs && lexer->lookahead == '\t') {
    next(lexer);
  }

  for (int i = 0; i < heredoc->length; i++) {
    if ((char)lexer->lookahead != heredoc->name[i]) {
      return false;
    }

    next(lexer);
  }

  return lexer->eof(lexer) || is_in(lexer->lookahead, "\r\n)`");
}

static bool heredoc_end(Scanner *scanner, TSLexer *lexer, Heredoc *heredoc) {
  bool has_tabs = heredoc->has_tabs;
  Heredoc *end = &scanner->heredocs[scanner->count];

  lexer->mark_end(lexer);
  memmove(heredoc, heredoc + 1, (size_t)(end - heredoc - 1) * sizeof(Heredoc));
  scanner->count--;
  scanner->open--;

  return found(lexer, has_tabs ? HEREDOC_END_WITH_TABS : HEREDOC_END);
}

static bool heredoc_lines(Scanner *scanner, TSLexer *lexer) {
  Heredoc *heredoc = heredoc_of(scanner, scanner->open - 1);
  bool has_text = false;
  bool is_start = lexer->get_column(lexer) == 0;

  while (!lexer->eof(lexer)) {
    if (is_start) {
      lexer->mark_end(lexer);

      if (closes(heredoc, lexer)) {
        return has_text ? found(lexer, HEREDOC_TEXT) : heredoc_end(scanner, lexer, heredoc);
      }

      has_text |= lexer->get_column(lexer) > 0;
    }

    int32_t c = lexer->lookahead;

    if (!heredoc->is_raw && (c == '$' || c == '`')) {
      lexer->mark_end(lexer);
      next(lexer);

      if (c == '`' || is_letter(lexer->lookahead) || is_digit(lexer->lookahead) || is_in(lexer->lookahead, "{(*@#?-$!")) {
        return has_text && found(lexer, HEREDOC_TEXT);
      }

      has_text = true;
      is_start = false;

      continue;
    }

    if (lexer->eof(lexer)) {
      break;
    }

    next(lexer);

    if (c == '\\' && !heredoc->is_raw && lexer->lookahead != '\n') {
      next(lexer);
    }

    has_text = true;
    is_start = c == '\n';
  }

  if (has_text) {
    lexer->mark_end(lexer);

    return found(lexer, HEREDOC_TEXT);
  }

  return heredoc_end(scanner, lexer, heredoc);
}

static bool backtick(Scanner *scanner, TSLexer *lexer, const bool *valid) {
  if (scanner->in_backticks ? !valid[BACKTICK_CLOSE] : !valid[BACKTICK_OPEN]) {
    return false;
  }

  next(lexer);
  lexer->mark_end(lexer);
  scanner->in_backticks = !scanner->in_backticks;

  return found(lexer, scanner->in_backticks ? BACKTICK_OPEN : BACKTICK_CLOSE);
}

// The blanks before what comes next, and the lines when they end nothing.
static bool blanks(Scanner *scanner, TSLexer *lexer, const bool *valid, bool *is_continued) {
  for (;;) {
    if (lexer->lookahead == '\n' && (waiting(scanner) || valid[NEWLINE])) {
      return false;
    }

    if (is_blank(lexer->lookahead)) {
      skip(lexer);
    } else if (lexer->lookahead == '\\') {
      skip(lexer);

      if (!is_line_end(lexer) && !lexer->eof(lexer)) {
        return false;
      }

      line_end(lexer);
      *is_continued = true;
    } else {
      return !lexer->eof(lexer);
    }
  }
}

static bool scan(Scanner *scanner, TSLexer *lexer, const bool *valid) {
  lexer->mark_end(lexer);

  bool is_recovering = valid[RECOVERING];
  bool is_continued = false;
  bool is_found = false;

  if (!is_recovering) {
    if (valid[HEREDOC_TEXT] && scanner->open > 0) {
      return heredoc_lines(scanner, lexer);
    }

    if (is_of_dialect(scanner, lexer, valid, &is_found)) {
      return is_found;
    }

    if (valid[CONCAT]) {
      int32_t sign = lexer->lookahead;

      if (goes_on(scanner, lexer, &is_continued)) {
        return found(lexer, CONCAT);
      }

      // It went over it to know
      if (is_in(sign, "<>(}")) {
        return sign == '<' && valid[HEREDOC_ARROW] && arrow(scanner, lexer);
      }
    }

    if (valid[REGEX_CONCAT] && !lexer->eof(lexer) && !is_blank(lexer->lookahead)) {
      return lexer->lookahead != ')' && found(lexer, REGEX_CONCAT);
    }

    int32_t c = lexer->lookahead;

    if (valid[ARITHMETIC_CONCAT] && (is_letter(c) || is_digit(c) || is_in(c, "$`\"'"))) {
      return found(lexer, ARITHMETIC_CONCAT);
    }

    if (valid[STRING_DOLLAR]) {
      return c == '$' ? dollar(lexer, valid) : c == '`' && backtick(scanner, lexer, valid);
    }
  }

  // <<\EOF
  if (valid[HEREDOC_START] && !is_recovering) {
    while (lexer->lookahead == ' ' || lexer->lookahead == '\t') {
      skip(lexer);
    }

    return heredoc_start(scanner, lexer);
  }

  bool is_there = blanks(scanner, lexer, valid, &is_continued);

  // The lexer of tree-sitter can't end a file after a `\` and its line break
  if (!is_there && lexer->eof(lexer) && valid[CONTINUED_END] && !is_recovering && is_continued) {
    lexer->mark_end(lexer);

    return found(lexer, CONTINUED_END);
  }

  if (lexer->lookahead == '\n' && waiting(scanner) && valid[HEREDOC_BODY_START]) {
    skip(lexer);
    lexer->mark_end(lexer);
    scanner->open++;

    return found(lexer, HEREDOC_BODY_START);
  }

  if (is_recovering) {
    return false;
  }

  if (lexer->lookahead == '\n' && valid[NEWLINE]) {
    next(lexer);
    lexer->mark_end(lexer);

    return found(lexer, NEWLINE);
  }

  if (!is_there) {
    return false;
  }

  int32_t c = lexer->lookahead;

  if (is_next_of_dialect(scanner, lexer, valid, &is_found)) {
    return is_found;
  }

  if ((valid[ASSIGNED] || valid[DECLARED]) && is_letter(c)) {
    return name(lexer, valid);
  }

  if (valid[FILE_DESCRIPTOR] && (is_digit(c) || c == '{')) {
    return descriptor(lexer);
  }

  if (valid[HEREDOC_ARROW] && c == '<') {
    next(lexer);

    return arrow(scanner, lexer);
  }

  if (valid[COMMAND_ARITHMETIC_OPEN] && c == '(') {
    return arithmetic(lexer, COMMAND_ARITHMETIC_OPEN);
  }

  if (valid[ENTRY_OPEN] && c == '[') {
    next(lexer);
    lexer->mark_end(lexer);

    return balanced(lexer, '[', ']') && is_assignment(lexer) && found(lexer, ENTRY_OPEN);
  }

  if (c == '$') {
    return dollar(lexer, valid);
  }

  return c == '`' && backtick(scanner, lexer, valid);
}

static unsigned serialize(Scanner *scanner, char *buffer) {
  unsigned size = 0;

  buffer[size++] = (char)scanner->in_backticks;
  buffer[size++] = (char)scanner->has_tabs;
  buffer[size++] = (char)scanner->braces;
  buffer[size++] = (char)scanner->open;
  buffer[size++] = (char)scanner->count;

  for (int i = 0; i < scanner->count; i++) {
    Heredoc *heredoc = &scanner->heredocs[i];

    buffer[size++] = (char)heredoc->is_raw;
    buffer[size++] = (char)heredoc->has_tabs;
    buffer[size++] = (char)heredoc->level;
    buffer[size++] = (char)heredoc->length;
    memcpy(&buffer[size], heredoc->name, heredoc->length);
    size += heredoc->length;
  }

  return size;
}

static void deserialize(Scanner *scanner, const char *buffer, unsigned length) {
  unsigned size = 0;

  memset(scanner, 0, sizeof(Scanner));

  if (length == 0) {
    return;
  }

  scanner->in_backticks = buffer[size++];
  scanner->has_tabs = buffer[size++];
  scanner->braces = (uint8_t)buffer[size++];
  scanner->open = (uint8_t)buffer[size++];
  scanner->count = (uint8_t)buffer[size++];

  for (int i = 0; i < scanner->count; i++) {
    Heredoc *heredoc = &scanner->heredocs[i];

    heredoc->is_raw = buffer[size++];
    heredoc->has_tabs = buffer[size++];
    heredoc->level = (uint8_t)buffer[size++];
    heredoc->length = (uint8_t)buffer[size++];
    memcpy(heredoc->name, &buffer[size], heredoc->length);
    size += heredoc->length;
  }
}

#define SHELL_SCANNER(shell)                                                                                   \
  void *tree_sitter_##shell##_external_scanner_create(void) { return ts_calloc(1, sizeof(Scanner)); }          \
                                                                                                               \
  void tree_sitter_##shell##_external_scanner_destroy(void *payload) { ts_free(payload); }                     \
                                                                                                               \
  unsigned tree_sitter_##shell##_external_scanner_serialize(void *payload, char *buffer) {                     \
    return serialize(payload, buffer);                                                                         \
  }                                                                                                            \
                                                                                                               \
  void tree_sitter_##shell##_external_scanner_deserialize(void *payload, const char *buffer, unsigned size) {  \
    deserialize(payload, buffer, size);                                                                        \
  }                                                                                                            \
                                                                                                               \
  bool tree_sitter_##shell##_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {         \
    return scan(payload, lexer, valid);                                                                        \
  }
