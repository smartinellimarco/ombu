#include "_last_line.h"

#include <string.h>

// The tab a recipe starts with. Where there is no rule above it, a line with a tab can be of make too: an
// assignment, a directive or a rule, and only its text says which one it is.

enum TokenType {
  RECIPE_TAB,
  FIRST_TAB,
  LOOSE_TAB,
  FIRST_BARE,
  NEXT_BARE,
  CONDITION_END,
  DEFINE_END,
  FILE_END,
};

enum { MAX_WORD = 16 };

static const char *const DIRECTIVES[] = {
    "ifeq",    "ifneq",  "ifdef",    "ifndef",   "else",     "endif", "include", "-include", "sinclude", "define",
    "endef",   "export", "unexport", "override", "undefine", "vpath", "private", "load",     "-load",    NULL,
};

static const char *const FUNCTIONS[] = {"call", "error", "eval", "foreach", "if", "info", "warning", NULL};

static void next(TSLexer *lexer) { lexer->advance(lexer, false); }

static bool is_blank(int32_t c) { return c == ' ' || c == '\t'; }

static bool is_line_end(int32_t c) { return c == '\n' || c == '\r'; }

static bool is_end(TSLexer *lexer) { return lexer->eof(lexer) || is_line_end(lexer->lookahead); }

static bool is_one_in(int32_t c, const char *signs) { return c > 0 && c < 128 && strchr(signs, (char)c) != NULL; }

static bool is_letter(int32_t c) { return (c >= 'a' && c <= 'z') || c == '-'; }

static bool is_one_of(const char *word, const char *const *words) {
  for (; *words != NULL; words++) {
    if (strcmp(word, *words) == 0) {
      return true;
    }
  }

  return false;
}

static void blanks(TSLexer *lexer) {
  while (is_blank(lexer->lookahead)) {
    next(lexer);
  }
}

// A word in small letters, as the names of the directives and the functions are.
static void letters(TSLexer *lexer, char *word) {
  int size = 0;

  while (is_letter(lexer->lookahead) && size < MAX_WORD - 1) {
    word[size++] = (char)lexer->lookahead;
    next(lexer);
  }

  word[size] = 0;
}

// Up to a blank or a sign out of any bracket. The last character is what came before it.
static int32_t name(TSLexer *lexer, int32_t last) {
  int depth = 0;

  while (!is_end(lexer)) {
    int32_t c = lexer->lookahead;

    if (depth == 0 && (is_blank(c) || c == '=' || c == ':')) {
      break;
    }

    depth += (c == '(' || c == '{') - (c == ')' || c == '}');
    last = c;
    next(lexer);
  }

  return last;
}

// `A=b c` runs a command, and `A=b` is only an assignment.
static bool runs_after_value(TSLexer *lexer) {
  name(lexer, 0);

  while (lexer->lookahead == '=' || lexer->lookahead == ':') {
    next(lexer);
    name(lexer, 0);
  }

  blanks(lexer);

  return !is_end(lexer);
}

static void line_ends(TSLexer *lexer) {
  while (is_line_end(lexer->lookahead)) {
    next(lexer);
  }
}

// `(cd a; b)`, `[ a ]` and `:`, which nothing of make starts with. A `-` or a `+` can be before them.
static bool starts_as_shell(TSLexer *lexer) {
  if (is_one_in(lexer->lookahead, "-+")) {
    next(lexer);

    return is_one_in(lexer->lookahead, "@([{");
  }

  if (lexer->lookahead == ':') {
    next(lexer);

    return is_blank(lexer->lookahead) || lexer->lookahead == ';' || is_end(lexer);
  }

  return is_one_in(lexer->lookahead, "@([{");
}

// Whether a line with no tab is of the shell: some words with no `=` after the first and no `:` after any, which in make
// say nothing.
static bool is_bare(TSLexer *lexer) {
  char word[MAX_WORD];
  int words = 0;
  bool is_expansion = lexer->lookahead == '$';

  if (starts_as_shell(lexer)) {
    return true;
  }

  // `$$(a)`, which is of the shell
  if (is_expansion) {
    next(lexer);

    if (lexer->lookahead == '$') {
      return true;
    }
  }

  // `.if` of BSD make, and not `./a`
  if (lexer->lookahead == '.') {
    next(lexer);

    if (lexer->lookahead != '/') {
      return false;
    }
  }

  letters(lexer, word);

  if (is_one_of(word, DIRECTIVES) || strcmp(word, "if") == 0) {
    return false;
  }

  while (!is_end(lexer) && lexer->lookahead != '#') {
    // `A += b`
    if (words == 1 && is_one_in(lexer->lookahead, "=:?+!")) {
      return false;
    }

    name(lexer, 0);
    words++;

    if (words == 1 && is_one_in(lexer->lookahead, "=:")) {
      return false;
    }

    // `a b: c`, and not `a b:c d=e`
    if (is_one_in(lexer->lookahead, "=:")) {
      bool is_colon = lexer->lookahead == ':';

      next(lexer);

      if (is_colon && (is_blank(lexer->lookahead) || is_end(lexer))) {
        return false;
      }
    }

    blanks(lexer);
  }

  if (words != 1 || !is_expansion) {
    return words > 1;
  }

  line_ends(lexer);
  blanks(lexer);

  return !is_end(lexer) && is_bare(lexer);
}

// Whether a line, after its tab, is of a recipe. The first one of a file is of a `define`, where a recipe is likely.
static bool is_recipe(TSLexer *lexer, bool is_first) {
  char word[MAX_WORD];

  blanks(lexer);

  if (is_end(lexer) || lexer->lookahead == '#') {
    return false;
  }

  int32_t last = lexer->lookahead;

  if (starts_as_shell(lexer)) {
    return true;
  }

  bool is_call = false;

  if (last == '$') {
    next(lexer);

    if (lexer->lookahead == '(' || lexer->lookahead == '{') {
      next(lexer);
      letters(lexer, word);
      is_call = is_one_of(word, FUNCTIONS);

      // The rest of what is in the bracket
      for (int depth = 1; depth > 0 && !is_end(lexer); next(lexer)) {
        int32_t c = lexer->lookahead;

        depth += (c == '(' || c == '{') - (c == ')' || c == '}');
      }

      // `$(Q)(cd a; b)`
      if (lexer->lookahead == '(') {
        return true;
      }
    }
  } else {
    letters(lexer, word);

    if (is_one_of(word, DIRECTIVES) && (is_blank(lexer->lookahead) || is_end(lexer))) {
      return false;
    }
  }

  last = name(lexer, last);

  if (lexer->lookahead == '=') {
    next(lexer);

    return is_first && !is_one_in(last, ":?+!") && !is_blank(lexer->lookahead) && runs_after_value(lexer);
  }

  if (lexer->lookahead == ':') {
    return false;
  }

  blanks(lexer);

  if (is_end(lexer)) {
    if (!is_first || is_call) {
      return false;
    }

    line_ends(lexer);

    // An expansion alone says nothing, and the line below it does
    return lexer->lookahead != '\t' || is_recipe(lexer, true);
  }

  // A sign alone, as in `A += b`
  while (is_one_in(lexer->lookahead, ":?+!")) {
    next(lexer);
  }

  return lexer->lookahead != '=';
}

void *tree_sitter_make_external_scanner_create(void) { return NULL; }

void tree_sitter_make_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_make_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_make_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}

// The end of the file, which can be the line that a `\` was to go on in.
static bool file_ends(TSLexer *lexer, const bool *valid) {
  while (is_blank(lexer->lookahead)) {
    lexer->advance(lexer, true);
  }

  while (lexer->lookahead == '\\') {
    lexer->advance(lexer, true);

    if (!is_line_end(lexer->lookahead)) {
      return false;
    }

    while (is_blank(lexer->lookahead) || is_line_end(lexer->lookahead)) {
      lexer->advance(lexer, true);
    }
  }

  return scan_file_end(lexer, valid, FILE_END);
}

static bool ends_line(TSLexer *lexer) {
  if (!is_end(lexer)) {
    return false;
  }

  line_ends(lexer);
  lexer->mark_end(lexer);
  lexer->result_symbol = CONDITION_END;

  return true;
}

// The start of a line of the shell that has no tab, where the first one of a `define` is so.
static bool bare(TSLexer *lexer, const bool *valid) {
  if (!valid[FIRST_BARE] && !valid[NEXT_BARE]) {
    return false;
  }

  while (is_blank(lexer->lookahead)) {
    lexer->advance(lexer, true);
  }

  lexer->mark_end(lexer);
  lexer->result_symbol = valid[NEXT_BARE] ? NEXT_BARE : FIRST_BARE;

  return !is_end(lexer) && (valid[NEXT_BARE] || is_bare(lexer));
}

bool tree_sitter_make_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  bool is_recovering = valid[RECIPE_TAB] && valid[CONDITION_END];

  // What a condition of BSD make has is apart by blanks, which can be at the end of its line too
  if (valid[CONDITION_END] && !is_recovering) {
    blanks(lexer);

    return ends_line(lexer);
  }

  // A `define` with no `endef` yet goes on up to the end
  if (valid[DEFINE_END] && !is_recovering && scan_file_end(lexer, valid, DEFINE_END)) {
    return true;
  }

  // A line that can end has none of the others below
  if (valid[FILE_END] && !is_recovering) {
    return file_ends(lexer, valid);
  }

  while (is_line_end(lexer->lookahead)) {
    lexer->advance(lexer, true);
  }

  if (lexer->lookahead != '\t' || lexer->get_column(lexer) != 0) {
    return !is_recovering && bare(lexer, valid);
  }

  next(lexer);
  lexer->mark_end(lexer);

  if (valid[RECIPE_TAB]) {
    lexer->result_symbol = RECIPE_TAB;

    return true;
  }

  lexer->result_symbol = valid[FIRST_TAB] ? FIRST_TAB : LOOSE_TAB;

  return is_recipe(lexer, valid[FIRST_TAB]);
}
