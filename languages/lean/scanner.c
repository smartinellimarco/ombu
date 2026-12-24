#include "tree_sitter/alloc.h"
#include "tree_sitter/parser.h"
#include <stddef.h>
#include <string.h>

enum Token {
  COMMAND,
  LINE,
  VALUE_START,
  BODY_START,
  BLOCK_START,
  TACTICS_START,
  BARS_START,
  STEPS_START,
  BRACES_START,
  LET_START,
  HEADER_START,
  END,
  EMPTY,
  NAMED,
  DERIVING,
  CLOSED,
  BAR,
  COMMA,
  AT,
  CATCH,
  DECREASING_BY,
  ELSE,
  FINALLY,
  THEN,
  TERMINATION_BY,
  USING,
  WHERE,
  WITH,
  LOOP_DO,
  ABSOLUTE_START,
  ABSOLUTE_BAR,
  ABSOLUTE_END,
  THEN_TACTIC,
  COLON,
  DEFINES,
  ASSIGNS,
  SUFFIX,
  FACTORIAL,
  BIPRODUCT,
  COMMENT_REST,
  JSX_REST,
  RECOVERING,
  NOTHING,
};

enum { MAX_DEPTH = 120, MAX_WORD = 20, MAX_AHEAD = 200 };

typedef struct {
  uint16_t column;
  // The token that starts it, and `LET_START` if its first word is a `let`
  uint8_t kind;
  // It starts in a line of its own, and not after the `by` that opens it
  bool on_new_line;
  // What is after a `then`, and after an `else`
  bool is_then;
  bool is_else;
  // An `if` in it has no `else` yet
  bool wants_else;
} Block;

// The blocks that are open, the outermost first, and the column of the command they are in
typedef struct {
  uint8_t depth;
  uint16_t base;
  bool after_then;
  bool after_else;
  bool wants_else;
  // The end of a block can be after the blanks and not before: the column of it, from 1, and if they had a line
  uint16_t after_blank;
  bool on_new_line;
  // What was found is after a comment, which goes before it
  bool waits;
  Block blocks[MAX_DEPTH];
} Scanner;

// The next code: where it is and how it starts
typedef struct {
  bool on_new_line;
  // The token that is found goes here, and not where the code before it ends
  bool is_marked;
  bool after_blank;
  bool after_comment;
  bool at_end;
  // `/-- a -/`, over a `|`
  bool is_of_bar;
  // `:` or `:=`
  enum Token colon;
  // `+ a`, which goes on with the line above it
  bool is_operator;
  // `n !`
  bool is_factorial;
  // `:term*` of `$(a):term*`
  bool is_suffix;
  uint16_t column;
  int32_t first;
  char word[MAX_WORD];
} Ahead;

static const char *const CLOSING_WORDS[] = {
    "at", "catch", "decreasing_by", "else", "finally", "then", "termination_by", "using", "where", "with", "do",
};

// What goes with a term below, or after a `;`
static const char *const STARTS_LET[] = {
    "assert!", "dbg_trace", "debug_assert!", "have",  "have'",    "haveI",    "haveI'",
    "let",     "let'",      "letI",          "letI'", "let_expr", "suffices", NULL,
};

// Where a command starts, whatever its column
static const char *const STARTS_COMMAND[] = {
    "abbrev",   "axiom",     "class",  "def",     "end",       "example", "inductive", "instance", "lemma",
    "mutual",   "namespace", "opaque", "section", "structure", "theorem", "universe",  "variable", NULL,
};

// These are one line, so the next one is another command, whatever its column
static const char *const OF_ONE_LINE[] = {"end", "mutual", "namespace", "section", NULL};

static const char *const MODIFIERS[] = {
    "local",     "meta",   "noncomputable", "nonrec", "partial", "private",
    "protected", "public", "scoped",        "unsafe", NULL,
};

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r' || c == '\n' || c == '\f'; }

static bool is_between(int32_t c, int32_t first, int32_t last) { return c >= first && c <= last; }

static bool is_ascii_symbol(int32_t c) { return c > 0 && c < 128 && strchr("-+*/<>=!&^%~\\|$@#?:", c) != NULL; }

static bool is_symbol(int32_t c) {
  return is_ascii_symbol(c) || is_between(c, 0x2190, 0x22ff) || is_between(c, 0x25a0, 0x25ff) ||
         is_between(c, 0x2900, 0x2aff) || is_between(c, 0x27c0, 0x27e5) || is_between(c, 0x27f0, 0x27ff) || c == 0xac ||
         c == 0xd7 || c == 0x2022;
}

// What goes with a sign, as in `→ₗ` and `×ˢ`
static bool is_mark(int32_t c) {
  return is_between(c, 0x2080, 0x209c) || is_between(c, 0x1d2c, 0x1d6a) || is_between(c, 0x2b0, 0x2ff) ||
         is_between(c, 0x2070, 0x207f) || c == 0x1d9c || c == '\'';
}

// `←`, `↑`, `⇑`, `¬`, `⊢`, `⊤`, `⊥`, `∅`, `∞`, `⋯` and the ones of `∀ x, a`
static bool starts_term(int32_t c) {
  static const int32_t THESE[] = {0x2190, 0x2191, 0x21d1, 0x21a5, 0xac,   0x22a2, 0x22a4, 0x22a5, 0x2205, 0x221e, 0x22ef,
                                  0x2200, 0x2203, 0x220f, 0x2210, 0x2211, 0x222b, 0x222e, 0x2a0d, 0x2a05, 0x2a06, 0x2a01,
                                  0x2a02, 0x22c0, 0x22c1, 0x22c2, 0x22c3, '@',    '#',    '!',    '?'};

  for (unsigned i = 0; i < sizeof(THESE) / sizeof(*THESE); i++) {
    if (c == THESE[i]) {
      return true;
    }
  }

  return false;
}

static bool is_closing(int32_t c) {
  return c == ')' || c == ']' || c == '}' || c == 0x27e9 || c == 0x203a || c == 0x27e7 || c == 0x27eb || c == 0x27ef ||
         c == 0x2046 || c == 0x230b || c == 0x2309 || c == 0x2984;
}

static bool is_opening(int32_t c) {
  return c == '(' || c == '[' || c == '{' || c == 0x27e8 || c == 0x2039 || c == 0x27e6 || c == 0x27ea || c == 0x27ee ||
         c == 0x2045 || c == 0x230a || c == 0x2308 || c == 0x2983;
}

static bool is_in_word(int32_t c) {
  return is_between(c, 'a', 'z') || is_between(c, 'A', 'Z') || is_between(c, '0', '9') || c == '_' || c == '\'' ||
         c == '!' || c == '?' || c == '.' || (c > 127 && !is_symbol(c) && !is_closing(c) && !is_opening(c) && c != 0xb7);
}

static bool starts_operand(int32_t c) { return !is_mark(c) && (is_in_word(c) || is_opening(c) || is_symbol(c)); }

static bool is_in(const char *const *words, const char *word) {
  for (int i = 0; words[i]; i++) {
    if (strcmp(words[i], word) == 0) {
      return true;
    }
  }

  return false;
}

static void next(TSLexer *lexer) { lexer->advance(lexer, false); }

static void skip_line(TSLexer *lexer) {
  while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
    next(lexer);
  }
}

// From after its `/-`, as one can have others inside
static void skip_comment(TSLexer *lexer) {
  int depth = 1;

  while (!lexer->eof(lexer) && depth > 0) {
    int32_t c = lexer->lookahead;

    next(lexer);

    if (c == '/' && lexer->lookahead == '-') {
      next(lexer);
      depth++;
    } else if (c == '-' && lexer->lookahead == '/') {
      next(lexer);
      depth--;
    }
  }
}

// `<b>{a}</b>}`, from after its `{`
static void skip_jsx(TSLexer *lexer) {
  int depth = 1;

  while (!lexer->eof(lexer) && depth > 0) {
    if (lexer->lookahead == '{') {
      depth++;
    } else if (lexer->lookahead == '}') {
      depth--;
    }

    next(lexer);
  }
}

static void read_word(TSLexer *lexer, char *word) {
  int length = 0;

  memset(word, 0, MAX_WORD);

  while (is_in_word(lexer->lookahead)) {
    if (length < MAX_WORD - 1) {
      word[length++] = lexer->lookahead < 128 ? (char)lexer->lookahead : '~';
    }

    next(lexer);
  }
}

// `+ a`, `→ₗ[R] a` and `|>.a`, but not `-a`
static bool read_operator(TSLexer *lexer, int32_t first) {
  bool is_pipe = first == '|' && lexer->lookahead == '>';

  while (is_symbol(lexer->lookahead) || is_mark(lexer->lookahead)) {
    next(lexer);
  }

  return !starts_term(first) && (is_pipe || is_blank(lexer->lookahead) || lexer->lookahead == '[');
}

static Block *top(Scanner *scanner) { return &scanner->blocks[scanner->depth - 1]; }

// A term goes on in any column that isn't of the block it is in
static bool has_margin(Block *block) {
  return block->on_new_line && block->kind != HEADER_START && block->kind != VALUE_START &&
         block->kind != BODY_START && block->kind != LET_START;
}

// Can the innermost block have many lines? What is after a `fun a =>` can't, but in a `do` what is after
// a `then` or in a `match` can.
static bool has_lines(Scanner *scanner) {
  for (int i = scanner->depth - 1; i >= 0; i--) {
    Block *block = &scanner->blocks[i];
    bool is_branch = block->is_then || block->is_else || (i > 0 && block[-1].kind == BARS_START);

    if (block->kind == BODY_START && !is_branch) {
      return false;
    }

    if (block->kind != BODY_START && block->kind != BARS_START && block->kind != VALUE_START) {
      return block->kind != TACTICS_START || i == scanner->depth - 1;
    }
  }

  return false;
}

// Is something at this column out of the innermost block? `LINE` is what starts a line, `BAR` is only
// out if it is of the alternatives of another, and any word that closes needs to be before the block.
static bool is_out(Scanner *scanner, uint16_t column, enum Token what) {
  for (int i = scanner->depth - 1; i >= 0; i--) {
    Block *block = &scanner->blocks[i];
    bool is_top = i == scanner->depth - 1;

    if (is_top && block->kind == BRACES_START) {
      break;
    }

    // `have a : let b := c; d` over the `|` of the `have`
    if (block->kind == LET_START && what == BAR && column < block->column) {
      return true;
    }

    // One more line of it, which in the body of a `|` can be at the column of the `|`
    if (is_top && what == LINE && block->kind != BARS_START && column == block->column &&
        (has_margin(block) || block->kind == LET_START ||
         (block->kind == BODY_START && column > scanner->base && has_lines(scanner)))) {
      return false;
    }

    if (column == block->column && block->kind != HEADER_START) {
      if (!is_top && (what == LINE || what == BAR) && (what == BAR) == (block->kind == BARS_START)) {
        return true;
      }
    } else if (has_margin(block)) {
      return column < block->column;
    }
  }

  return scanner->depth > 0 && what == LINE && column <= scanner->base;
}

// The first column of the blocks that are out of this one
static int margin(Scanner *scanner, int block) {
  for (int i = block - 1; i >= 0; i--) {
    if (has_margin(&scanner->blocks[i])) {
      return scanner->blocks[i].column;
    }
  }

  return scanner->base;
}

// Can a block start at this column, in a line of its own? It can be the one of the line it is of:
//     exact foo fun x =>
//     bar
static bool opens(Scanner *scanner, uint16_t column) {
  int first = margin(scanner, scanner->depth);

  return column >= first && column > scanner->base;
}

// The block that this is one more line of, whatever its column, or -1:
//     (have a := b
//     have c := d)
//     calc a = b := c
//       _ = d := e
static int block_below(Scanner *scanner, Ahead *ahead) {
  int i = scanner->depth - 1;

  while (i >= 0 && !has_margin(&scanner->blocks[i])) {
    Block *block = &scanner->blocks[i];
    bool is_let = block->kind == LET_START && ahead->column <= block->column && is_in(STARTS_LET, ahead->word);
    bool is_step = block->kind == STEPS_START && strcmp(ahead->word, "_") == 0;

    if (is_let) {
      return ahead->column > margin(scanner, i) ? i : -1;
    }

    // No tactic is a `_`, so it can be under its `calc`
    if (is_step) {
      return ahead->column >= margin(scanner, i) ? i : -1;
    }

    i--;
  }

  return -1;
}

// `{`, `⟨` or `by`: a command doesn't start so, and in the first column it is of the line above
static bool is_of_term(Ahead *ahead) {
  static const char *const WORDS[] = {
      "by", "calc", "do", "for", "fun", "have", "if", "let", "match", "return", "show", "try", "unless", "while", NULL,
  };

  return is_opening(ahead->first) || ahead->first == '`' || ahead->first == '"' || is_in(WORDS, ahead->word);
}

// The block that can start here, if any
static enum Token starting(const bool *valid) {
  static const enum Token STARTS[] = {VALUE_START, BODY_START, BLOCK_START, TACTICS_START, STEPS_START, BRACES_START,
                                      HEADER_START};

  for (int i = 0; i < 7; i++) {
    if (valid[STARTS[i]]) {
      return STARTS[i];
    }
  }

  return NOTHING;
}

// What starts something is at its first sign, and what ends it is where the code before it does
static bool is_start(Scanner *scanner, const bool *valid, TSLexer *lexer, Ahead *ahead) {
  int32_t c = lexer->lookahead;

  if (valid[RECOVERING]) {
    return false;
  }

  if (starting(valid) != NOTHING) {
    return true;
  }

  if ((valid[BARS_START] && (c == '|' || c == '/')) || (valid[ABSOLUTE_START] && c == '|')) {
    return !ahead->on_new_line || !is_out(scanner, ahead->column, BAR);
  }

  bool is_line = ahead->on_new_line && scanner->depth > 0 &&
                 (top(scanner)->column == ahead->column || is_out(scanner, ahead->column, LINE));

  return valid[LET_START] && (c == 'a' || c == 'd' || c == 'h' || c == 'l' || c == 's') && !is_line;
}

// `/-- a -/`, which can be more to the right than the code below it
static void read_doc(Scanner *scanner, TSLexer *lexer, const bool *valid, Ahead *ahead) {
  bool can_be_bar = valid[BARS_START] || (scanner->depth > 0 && top(scanner)->kind == BARS_START);
  bool is_above = false;

  skip_comment(lexer);

  while (is_blank(lexer->lookahead)) {
    is_above |= lexer->lookahead == '\n';
    next(lexer);
  }

  ahead->is_of_bar = can_be_bar && lexer->lookahead == '|';

  uint16_t column = (uint16_t)lexer->get_column(lexer);

  if (is_above && !lexer->eof(lexer) && column < ahead->column) {
    ahead->column = column;
  }
}

static enum Token read_colon(TSLexer *lexer, int32_t first) {
  if (first != ':' || lexer->lookahead == ':') {
    return NOTHING;
  }

  if (lexer->lookahead != '=') {
    return COLON;
  }

  next(lexer);

  return DEFINES;
}

// `*`, `?`, `,*`, `,*,?` or `;*`
static bool read_many(TSLexer *lexer, int32_t first) {
  bool is_separator = first == ',' || first == ';' || first == '|';

  if (is_separator && lexer->lookahead == '*') {
    next(lexer);
  } else if (first != '*' && first != '?') {
    return false;
  }

  lexer->mark_end(lexer);

  if (first == ',' && lexer->lookahead == ',') {
    next(lexer);

    if (lexer->lookahead == '?') {
      next(lexer);
      lexer->mark_end(lexer);
    }
  }

  return true;
}

// Right after a `$(a)`, over the first sign of what follows
static bool read_suffix(TSLexer *lexer, Ahead *ahead) {
  if (ahead->first != ':') {
    return read_many(lexer, ahead->first);
  }

  if (!is_between(lexer->lookahead, 'a', 'z')) {
    return false;
  }

  while (is_between(lexer->lookahead, 'a', 'z') || is_between(lexer->lookahead, 'A', 'Z')) {
    next(lexer);
  }

  lexer->mark_end(lexer);

  if (strchr("*?,;|", lexer->lookahead < 128 ? (char)lexer->lookahead : ' ') && !lexer->eof(lexer)) {
    int32_t first = lexer->lookahead;

    next(lexer);
    read_many(lexer, first);
  }

  return true;
}

static Ahead look(Scanner *scanner, TSLexer *lexer, const bool *valid) {
  Ahead ahead = {.colon = NOTHING};

  for (;;) {
    while (is_blank(lexer->lookahead)) {
      ahead.on_new_line |= lexer->lookahead == '\n';
      ahead.after_blank = true;
      lexer->advance(lexer, true);
    }

    ahead.column = (uint16_t)lexer->get_column(lexer);
    ahead.first = lexer->lookahead;

    if (lexer->eof(lexer)) {
      break;
    }

    if (!ahead.after_comment && is_start(scanner, valid, lexer, &ahead)) {
      lexer->mark_end(lexer);
      ahead.is_marked = true;
    }

    bool can_be_suffix = valid[SUFFIX] && !valid[RECOVERING] && !ahead.after_blank && !ahead.after_comment;

    if (can_be_suffix && strchr(":*?,;|", ahead.first < 128 ? (char)ahead.first : ' ')) {
      next(lexer);
      ahead.is_suffix = read_suffix(lexer, &ahead);
      ahead.colon = ahead.is_suffix ? NOTHING : read_colon(lexer, ahead.first);

      return ahead;
    }

    if (is_in_word(ahead.first) && ahead.first != '!') {
      read_word(lexer, ahead.word);
      return ahead;
    }

    next(lexer);

    if (ahead.first == '-' && lexer->lookahead == '-') {
      skip_line(lexer);
    } else if (ahead.first == '/' && lexer->lookahead == '-') {
      next(lexer);

      // `/-- a -/` and `/-! b -/` are of the code
      if (lexer->lookahead == '-' || lexer->lookahead == '!') {
        read_doc(scanner, lexer, valid, &ahead);
        return ahead;
      }

      skip_comment(lexer);
    } else if (ahead.first == '%' && lexer->lookahead == '$') {
      // `by%$a`: it is where a comment can be
      next(lexer);
      read_word(lexer, ahead.word);
    } else {
      ahead.colon = read_colon(lexer, ahead.first);

      if (ahead.colon != NOTHING) {
        return ahead;
      }

      ahead.is_factorial = ahead.first == '!' && !starts_operand(lexer->lookahead);
      ahead.is_operator = ahead.first != '|' && is_symbol(ahead.first) && read_operator(lexer, ahead.first);
      return ahead;
    }

    ahead.after_comment = true;
  }

  ahead.on_new_line = ahead.at_end = true;
  ahead.column = 0;

  return ahead;
}

static bool found(TSLexer *lexer, enum Token token) {
  lexer->result_symbol = token;

  return true;
}

static bool wait(Scanner *scanner) {
  scanner->waits = true;

  return false;
}

// A token with what was read of it
static bool read(Scanner *scanner, TSLexer *lexer, Ahead *ahead, enum Token token) {
  if (ahead->after_comment) {
    return wait(scanner);
  }

  lexer->mark_end(lexer);

  return found(lexer, token);
}

static bool *wants_else(Scanner *scanner) {
  return scanner->depth > 0 ? &top(scanner)->wants_else : &scanner->wants_else;
}

// A token with nothing in it, which the next one starts after
static bool leave(Scanner *scanner, TSLexer *lexer, Ahead *ahead, enum Token token) {
  scanner->after_blank = ahead->is_marked ? ahead->column + 1 : 0;
  scanner->on_new_line = ahead->on_new_line;

  return found(lexer, token);
}

static bool end(Scanner *scanner, TSLexer *lexer, Ahead *ahead) {
  bool is_then = top(scanner)->is_then;

  scanner->depth--;

  if (is_then) {
    *wants_else(scanner) = true;
  }

  return leave(scanner, lexer, ahead, END);
}

static bool start(Scanner *scanner, TSLexer *lexer, Ahead *ahead, enum Token token) {
  if (ahead->after_comment) {
    return wait(scanner);
  }

  if (scanner->depth == MAX_DEPTH) {
    return false;
  }

  bool is_let = (token == VALUE_START || token == BODY_START) && is_in(STARTS_LET, ahead->word);

  scanner->blocks[scanner->depth++] = (Block){
      .column = ahead->column,
      .kind = is_let ? LET_START : token,
      .on_new_line = ahead->on_new_line,
      .is_then = scanner->after_then,
      .is_else = scanner->after_else,
  };
  scanner->after_then = scanner->after_else = false;

  return found(lexer, token);
}

static enum Token closing_word(const char *word) {
  if (strcmp(word, "deriving") == 0) {
    return DERIVING;
  }

  for (int i = 0; i < 11; i++) {
    if (strcmp(CLOSING_WORDS[i], word) == 0) {
      return AT + i;
    }
  }

  return NOTHING;
}

// `a <;> b` ends the value of `have c := a`
static bool is_then_tactic(TSLexer *lexer, Ahead *ahead) {
  if (ahead->first != '<' || lexer->lookahead != ';') {
    return false;
  }

  next(lexer);
  next(lexer);

  return true;
}

static enum Token closing(Ahead *ahead, TSLexer *lexer) {
  if (is_then_tactic(lexer, ahead)) {
    return THEN_TACTIC;
  }

  if (ahead->first == ',') {
    return COMMA;
  }

  if (ahead->colon != NOTHING || !ahead->after_blank) {
    return ahead->colon;
  }

  return closing_word(ahead->word);
}

// `let a := b; c` ends the value, and `by a; b` are two lines
static bool closes_at_semicolon(Scanner *scanner) {
  for (int i = scanner->depth - 1; i >= 0; i--) {
    Block *block = &scanner->blocks[i];
    bool is_line = block->kind == BODY_START || block->kind == BARS_START || block->kind == STEPS_START;

    if (block->is_then || !is_line) {
      return block->kind == VALUE_START;
    }
  }

  return false;
}

// After a `|` that isn't alone: is there one that closes it, right after some code?
static bool is_absolute(TSLexer *lexer) {
  int depth = 0;
  int32_t before = '|';

  for (int i = 0; i < MAX_AHEAD && !lexer->eof(lexer) && lexer->lookahead != '\n'; i++) {
    int32_t c = lexer->lookahead;

    next(lexer);

    if (is_opening(c)) {
      depth++;
    } else if (is_closing(c)) {
      depth--;
    } else if (c == '|' && depth == 0 && before != '|' && !is_blank(before)) {
      return true;
    }

    if (depth < 0 || (before == '=' && c == '>') || c == 0x21a6) {
      return false;
    }

    before = c;
  }

  return false;
}

// After a `⨁`: is there a comma for it? The one of `⨁ fun a => ∑ b, c` isn't.
static bool is_quantifier(TSLexer *lexer) {
  int depth = 0;
  int32_t before = 0;

  for (int i = 0; i < MAX_AHEAD && !lexer->eof(lexer) && lexer->lookahead != '\n'; i++) {
    int32_t c = lexer->lookahead;

    depth += is_opening(c) - is_closing(c);

    if (c == ',' && depth == 0) {
      return true;
    }

    if (depth < 0 || (before == '=' && c == '>') || c == 0x21a6) {
      return false;
    }

    before = c;
    next(lexer);
  }

  return false;
}

// Over the first word: the one that is after all of the `private`, `protected`…
static void read_after_modifiers(TSLexer *lexer, Ahead *ahead, char *word) {
  memcpy(word, ahead->word, MAX_WORD);

  while (is_in(MODIFIERS, word)) {
    while (lexer->lookahead == ' ') {
      next(lexer);
    }

    read_word(lexer, word);
  }
}

// `deriving instance A for B` is a command, and `deriving A` of the one above it
static bool derives_instance(TSLexer *lexer) {
  Ahead ahead = {.colon = NOTHING};
  char word[MAX_WORD];

  while (lexer->lookahead == ' ') {
    next(lexer);
  }

  read_word(lexer, ahead.word);
  read_after_modifiers(lexer, &ahead, word);

  return strcmp(word, "instance") == 0;
}

// `private mk ::`
static bool is_constructor(TSLexer *lexer, Ahead *ahead) {
  char word[MAX_WORD];

  read_after_modifiers(lexer, ahead, word);

  while (lexer->lookahead == ' ') {
    next(lexer);
  }

  if (word[0] == 0 || lexer->lookahead != ':') {
    return false;
  }

  next(lexer);

  return lexer->lookahead == ':';
}

// Over something that starts a line, and isn't a word that closes
static bool scan_line(Scanner *scanner, TSLexer *lexer, const bool *valid, Ahead *ahead) {
  bool goes_on = ahead->is_operator || ahead->first == '"';
  bool is_term = goes_on || is_of_term(ahead);

  bool is_attribute = ahead->first == '@' && lexer->lookahead == '[';

  // `private def a`
  char word[MAX_WORD];
  read_after_modifiers(lexer, ahead, word);

  bool starts_command = (ahead->column <= scanner->base && !is_term) || is_in(STARTS_COMMAND, word) ||
                        (is_attribute && scanner->depth == 0);

  int below = block_below(scanner, ahead);
  bool is_out_of_it =
      below >= 0 ? below < scanner->depth - 1 : is_out(scanner, ahead->column, goes_on ? NOTHING : LINE);

  // `@[inline] def a`, which no term has at the start of a line
  is_out_of_it |= is_attribute && scanner->depth > 0 && ahead->column != top(scanner)->column;

  // Under its `calc` there are only lines with a `_`
  is_out_of_it |= !goes_on && strcmp(ahead->word, "_") != 0 && scanner->depth > 0 &&
                  top(scanner)->kind == STEPS_START && ahead->column <= margin(scanner, scanner->depth - 1);

  // The text of a message can be at the first column
  is_out_of_it &= ahead->first != '"' || ahead->column > scanner->base;

  if (valid[END] && scanner->depth > 0 && (starts_command || is_out_of_it)) {
    return end(scanner, lexer, ahead);
  }

  // In broken code there can be blocks that nothing closed
  if (valid[COMMAND] && starts_command) {
    scanner->depth = 0;
    scanner->base = is_in(OF_ONE_LINE, word) ? UINT16_MAX : ahead->column;

    return found(lexer, COMMAND);
  }

  if (!valid[LINE] || scanner->depth == 0 || goes_on) {
    return false;
  }

  Block *block = top(scanner);

  bool is_update = scanner->depth > 1 && block->kind == STEPS_START && block[-1].kind == BRACES_START;

  // The first can be after the `calc` or the `with`, and the others below. What is after a `let` can be before it.
  if (below == scanner->depth - 1 || (is_update && !block->on_new_line) ||
      (block->kind == LET_START && ahead->column < block->column)) {
    block->column = ahead->column;
    block->on_new_line = true;
  }

  return ahead->column == block->column && found(lexer, LINE);
}

// Over a `|`, which was read
static bool scan_bar(Scanner *scanner, TSLexer *lexer, const bool *valid, Ahead *ahead) {
  if (valid[ABSOLUTE_END] && !ahead->after_blank) {
    return read(scanner, lexer, ahead, ABSOLUTE_END);
  }

  // `a |> b`
  if (lexer->lookahead == '>') {
    return false;
  }

  // `|- a`
  if (lexer->lookahead == '-' && ahead->after_blank) {
    next(lexer);

    if (!starts_operand(lexer->lookahead)) {
      return false;
    }
  }

  bool is_out_of_it = ahead->on_new_line && is_out(scanner, ahead->column, BAR);
  bool is_first = valid[BARS_START] && (ahead->on_new_line || !valid[BAR]);
  bool is_bar = valid[BAR] && !is_first && !is_out_of_it;
  bool can_be_absolute = valid[ABSOLUTE_START] && !is_blank(lexer->lookahead);

  // The comment goes before it
  if (ahead->after_comment && (is_bar || (is_first && !is_out_of_it))) {
    return wait(scanner);
  }

  // What is looked at from here on isn't of the token
  if (is_bar) {
    lexer->mark_end(lexer);
  }

  if (lexer->lookahead == '|') {
    next(lexer);

    // `a || b`
    if (!can_be_absolute || is_blank(lexer->lookahead) || lexer->lookahead == '|') {
      return false;
    }
  }

  if (can_be_absolute && is_absolute(lexer)) {
    if (ahead->after_comment) {
      return wait(scanner);
    }

    if (is_bar) {
      return found(lexer, ABSOLUTE_BAR);
    }

    return (ahead->on_new_line && scan_line(scanner, lexer, valid, ahead)) || found(lexer, ABSOLUTE_START);
  }

  if (is_out_of_it && valid[END]) {
    return end(scanner, lexer, ahead);
  }

  if (is_first) {
    return start(scanner, lexer, ahead, BARS_START);
  }

  // The first of them can be after the `with`, and the others below
  if (is_bar && ahead->on_new_line && scanner->depth > 0 && top(scanner)->kind == BARS_START) {
    top(scanner)->column = ahead->column;
    top(scanner)->on_new_line = true;
  }

  if (is_bar) {
    return found(lexer, BAR);
  }

  return valid[END] && scanner->depth > 0 && end(scanner, lexer, ahead);
}

// In what isn't read, a line at the first column starts again
static bool recover(Scanner *scanner, TSLexer *lexer, Ahead *ahead) {
  enum Token closes = closing(ahead, lexer);

  if (closes != NOTHING) {
    return read(scanner, lexer, ahead, closes);
  }

  if (ahead->first == '|' && lexer->lookahead != '|' && lexer->lookahead != '>') {
    return read(scanner, lexer, ahead, BAR);
  }

  if (ahead->on_new_line && ahead->column == 0 && !ahead->at_end && scanner->depth > 0 && !is_closing(ahead->first)) {
    scanner->depth = 0;
    scanner->base = 0;

    return found(lexer, COMMAND);
  }

  return false;
}

// `a := b` in a `do`, and not in the type of what is declared: `theorem a : if b then c else d := e`
static bool can_assign(Scanner *scanner) {
  for (int i = scanner->depth - 1; i >= 0; i--) {
    uint8_t kind = scanner->blocks[i].kind;

    if (kind == BLOCK_START || kind == VALUE_START || kind == BRACES_START) {
      return true;
    }

    if (kind == TACTICS_START) {
      return false;
    }
  }

  return false;
}

// Over what ends what is open, where it can't be a part of it
static bool scan_closing(Scanner *scanner, TSLexer *lexer, const bool *valid, Ahead *ahead, enum Token closes) {
  bool is_out_of_it = ahead->on_new_line && is_out(scanner, ahead->column, closes);

  // The `else` of an `if` that is around: `if a then if b then c else d else e`
  is_out_of_it |= closes == ELSE && !*wants_else(scanner);

  if (closes != NOTHING && valid[closes] && !is_out_of_it) {
    scanner->after_then = closes == THEN;
    scanner->after_else = closes == ELSE;

    if (closes == ELSE) {
      *wants_else(scanner) = false;
    }

    if (closes == LOOP_DO && !ahead->after_comment && scanner->depth > 0 && top(scanner)->kind == HEADER_START) {
      scanner->depth--;
    }

    return read(scanner, lexer, ahead, closes);
  }

  if (closes == DEFINES && valid[ASSIGNS] && can_assign(scanner)) {
    return read(scanner, lexer, ahead, ASSIGNS);
  }

  if (ahead->first == ';' && !closes_at_semicolon(scanner)) {
    return false;
  }

  return valid[END] && scanner->depth > 0 && end(scanner, lexer, ahead);
}

// `for a in b.map fun c => d do`: any other `do` is of a term
static bool is_in_header(Scanner *scanner, const bool *valid) {
  for (int i = scanner->depth - 1; i >= 0 && !has_margin(&scanner->blocks[i]); i--) {
    if (scanner->blocks[i].kind == HEADER_START) {
      return starting(valid) == NOTHING;
    }
  }

  return false;
}

static bool scan(Scanner *scanner, TSLexer *lexer, const bool *valid) {
  lexer->mark_end(lexer);

  if (valid[COMMENT_REST] && !valid[RECOVERING]) {
    skip_comment(lexer);
    lexer->mark_end(lexer);

    return found(lexer, COMMENT_REST);
  }

  if (valid[JSX_REST] && !valid[RECOVERING]) {
    skip_jsx(lexer);
    lexer->mark_end(lexer);

    return found(lexer, JSX_REST);
  }

  uint32_t column = lexer->get_column(lexer);
  bool after_blank = scanner->after_blank == column + 1;
  bool on_new_line = (valid[COMMAND] && column == 0) || (after_blank && scanner->on_new_line);

  Ahead ahead = look(scanner, lexer, valid);

  if (valid[RECOVERING]) {
    return recover(scanner, lexer, &ahead);
  }

  if (ahead.is_suffix) {
    return found(lexer, SUFFIX);
  }

  ahead.on_new_line |= on_new_line;
  ahead.after_blank |= after_blank;

  enum Token closes = closing(&ahead, lexer);
  bool does_close = closes != NOTHING || is_closing(ahead.first) || ahead.first == ';';

  if (closes == LOOP_DO && !valid[LOOP_DO] && !is_in_header(scanner, valid)) {
    does_close = false;
  }

  if (valid[NAMED] && is_constructor(lexer, &ahead)) {
    return found(lexer, NAMED);
  }

  // `iterate 2 simp`
  if (starting(valid) == TACTICS_START && is_between(ahead.first, '0', '9')) {
    return false;
  }

  // `{ : A }`
  if (closes == COLON && valid[BRACES_START]) {
    does_close = false;
  }

  if (starting(valid) != NOTHING) {
    bool is_empty = ahead.at_end || does_close || (ahead.first == '|' && !is_absolute(lexer)) ||
                    (ahead.on_new_line && !opens(scanner, ahead.column) && !is_of_term(&ahead));

    if (is_empty) {
      scanner->after_then = scanner->after_else = false;

      return leave(scanner, lexer, &ahead, EMPTY);
    }

    return start(scanner, lexer, &ahead, starting(valid));
  }

  if (ahead.at_end) {
    return valid[END] && scanner->depth > 0 && end(scanner, lexer, &ahead);
  }

  if (ahead.is_factorial && valid[FACTORIAL] && !ahead.on_new_line) {
    return read(scanner, lexer, &ahead, FACTORIAL);
  }

  if (valid[BIPRODUCT] && (ahead.first == 0x2a01 || ahead.first == 0x2a02) && !ahead.after_comment &&
      !(ahead.on_new_line && is_out(scanner, ahead.column, LINE))) {
    lexer->mark_end(lexer);

    return !is_quantifier(lexer) && found(lexer, BIPRODUCT);
  }

  if (ahead.first == '|') {
    return scan_bar(scanner, lexer, valid, &ahead);
  }

  if (closes == DERIVING && !(ahead.on_new_line && derives_instance(lexer))) {
    return valid[DERIVING] ? found(lexer, DERIVING) : scan_closing(scanner, lexer, valid, &ahead, closes);
  }

  if (does_close && closes != DERIVING) {
    return scan_closing(scanner, lexer, valid, &ahead, closes);
  }

  if (valid[LET_START] && is_in(STARTS_LET, ahead.word) &&
      !(ahead.on_new_line && scanner->depth > 0 &&
        (top(scanner)->column == ahead.column || is_out(scanner, ahead.column, LINE)))) {
    return start(scanner, lexer, &ahead, LET_START);
  }

  if (ahead.is_of_bar && !(ahead.on_new_line && is_out(scanner, ahead.column, BAR))) {
    return valid[BARS_START] && start(scanner, lexer, &ahead, BARS_START);
  }

  return ahead.on_new_line && scan_line(scanner, lexer, valid, &ahead);
}

void *tree_sitter_lean_external_scanner_create(void) { return ts_calloc(1, sizeof(Scanner)); }

void tree_sitter_lean_external_scanner_destroy(void *payload) { ts_free(payload); }

// All of it but the blocks that aren't open
static unsigned size_of(uint8_t depth) { return offsetof(Scanner, blocks) + depth * sizeof(Block); }

unsigned tree_sitter_lean_external_scanner_serialize(void *payload, char *buffer) {
  Scanner *scanner = payload;
  unsigned size = size_of(scanner->depth);

  memcpy(buffer, scanner, size);

  return size;
}

void tree_sitter_lean_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
  memset(payload, 0, sizeof(Scanner));

  if (length > 0) {
    memcpy(payload, buffer, length);
  }
}

bool tree_sitter_lean_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  Scanner *scanner = payload;
  bool goes_on = valid[SUFFIX] || valid[ELSE] || valid[CATCH] || valid[FINALLY] || valid[BARS_START] || valid[BAR];

  scanner->waits = false;

  if (!valid[CLOSED] || valid[RECOVERING]) {
    return scan(scanner, lexer, valid);
  }

  lexer->mark_end(lexer);

  if (goes_on && scan(scanner, lexer, valid)) {
    return true;
  }

  return !scanner->waits && found(lexer, CLOSED);
}
