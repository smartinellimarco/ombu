#include "bash.h"

enum TokenOfZsh {
  ARRAY_OPEN = DIALECT,
  BRACED_NAME,
  BRACED_WORD,
  CASE_OPEN,
  GROUP_OPEN,
  INDEX_OPEN,
  KEY_OPEN,
  LENGTH_SIGN,
  MODIFIER,
  FLAGS,
};

static const char *const BLANKS = " \t\r\n";

static void digits(TSLexer *lexer) {
  while (is_digit(lexer->lookahead)) {
    next(lexer);
  }
}

static void word(TSLexer *lexer) {
  while (is_letter(lexer->lookahead) || is_digit(lexer->lookahead)) {
    next(lexer);
  }
}

static void in_line(TSLexer *lexer) {
  while (lexer->lookahead == ' ' || lexer->lookahead == '\t') {
    next(lexer);
  }
}

// After the `(` that is there: `()` is what a function has after its name.
static bool has_something(TSLexer *lexer) {
  next(lexer);

  while (is_blank(lexer->lookahead)) {
    next(lexer);
  }

  return lexer->lookahead != ')';
}

// After a `$`, over what it expands.
static void expansion(TSLexer *lexer) {
  if (lexer->lookahead == '{') {
    next(lexer);
    balanced(lexer, '{', '}');
  } else if (lexer->lookahead == '(') {
    next(lexer);
    balanced(lexer, '(', ')');
  } else if (is_letter(lexer->lookahead)) {
    word(lexer);
  }
}

static bool ends_word(TSLexer *lexer) {
  return lexer->eof(lexer) || is_blank(lexer->lookahead) || is_in(lexer->lookahead, "|&;)<>");
}

// After a `<`: <1-9>
static bool range(TSLexer *lexer) {
  digits(lexer);

  if (lexer->lookahead != '-') {
    return false;
  }

  next(lexer);
  digits(lexer);

  return lexer->lookahead == '>';
}

// `a(b)` and `a<1-9>` are a word. A `}` that ends one is the one of a block, unless its `{` is in the word.
static bool goes_on_in_dialect(Scanner *scanner, TSLexer *lexer, int32_t c) {
  if (c == '(') {
    return has_something(lexer);
  }

  if (c == '<') {
    return range(lexer);
  }

  if (c == '}') {
    next(lexer);

    return scanner->braces > 0 || !ends_word(lexer);
  }

  return false;
}

// Whether the rest of a word closes what is open in it, with its quotes and its expansions.
static bool closes_in_word(TSLexer *lexer, int depth) {
  while (!lexer->eof(lexer) && !is_blank(lexer->lookahead) && !is_in(lexer->lookahead, "|&;>")) {
    int32_t c = lexer->lookahead;

    next(lexer);

    if (c == '\\') {
      next(lexer);
    } else if (c == '<') {
      if (!range(lexer)) {
        return false;
      }

      next(lexer);
    } else if (c == '"' || c == '\'' || c == '`') {
      quoted(lexer, c);
    } else if (c == '$') {
      expansion(lexer);
    } else if (c == '(') {
      balanced(lexer, '(', ')');
    } else if (c == ')') {
      return false;
    } else if (c == '{') {
      depth++;
    } else if (c == '}' && --depth == 0) {
      return true;
    }
  }

  return false;
}

// A piece of a word with a `{` in it, or with the `}` of one before. `{1..9}` is another thing, and so is a `{` that opens
// a block. `{a}>` has the name of a descriptor.
static bool braced(Scanner *scanner, TSLexer *lexer, const bool *valid) {
  int depth = scanner->braces;
  bool has_braces = false;
  bool is_cut = false;
  bool is_name = lexer->lookahead == '{';
  bool is_range = is_name;
  int dots = 0;

  if (lexer->lookahead == '#' || (valid[COMMAND_ARITHMETIC_OPEN] && is_in(lexer->lookahead, "{}"))) {
    return false;
  }

  while (!lexer->eof(lexer) && !is_blank(lexer->lookahead) && !is_in(lexer->lookahead, "|&;()<>\"'`$")) {
    int32_t c = lexer->lookahead;

    lexer->mark_end(lexer);
    next(lexer);
    is_cut = (c == '}' && depth == 0 && ends_word(lexer)) || (c == '\\' && (is_line_end(lexer) || lexer->eof(lexer)));

    if (is_cut) {
      break;
    }

    if (c == '\\') {
      next(lexer);
    }

    if (c == '{') {
      is_name &= !has_braces;
      is_range &= !has_braces;
      has_braces = true;
      depth++;
    } else if (c == '}') {
      has_braces = true;
      depth -= depth > 0;

      if (is_range && depth == 0 && dots > 1) {
        return false;
      }
    } else {
      is_name &= depth > 0 && (is_letter(c) || is_digit(c));
      is_range &= depth > 0 && (is_letter(c) || is_digit(c) || c == '-' || c == '.');
      dots += c == '.';
    }

    if (valid[BRACED_NAME] && c == '{' && depth == 1 && is_blank(lexer->lookahead)) {
      return false;
    }
  }

  if (!has_braces) {
    return false;
  }

  // The `}` of a block and a `\` at the end of the line aren't of it
  if (!is_cut) {
    lexer->mark_end(lexer);
  }

  while (is_line_end(lexer) && is_cut) {
    next(lexer);
  }

  if (is_name && depth == 0 && valid[FILE_DESCRIPTOR] && is_in(lexer->lookahead, "<>")) {
    return found(lexer, FILE_DESCRIPTOR);
  }

  scanner->braces = depth > 0 && closes_in_word(lexer, depth) ? depth : 0;

  return found(lexer, valid[BRACED_NAME] ? BRACED_NAME : BRACED_WORD);
}

// `(a|b) c` in a `case` is a pattern in brackets, and `(a|b)c)` one that starts with a group.
static bool group(TSLexer *lexer, const bool *valid) {
  next(lexer);
  lexer->mark_end(lexer);

  if (valid[CASE_OPEN]) {
    balanced(lexer, '(', ')');

    if (lexer->eof(lexer) || is_blank(lexer->lookahead) || lexer->lookahead == ';') {
      return found(lexer, CASE_OPEN);
    }

    return found(lexer, GROUP_OPEN);
  }

  while (is_blank(lexer->lookahead)) {
    next(lexer);
  }

  return lexer->lookahead != ')' && found(lexer, GROUP_OPEN);
}

// What delimits the argument of a flag, and its other half.
static int32_t other_half(int32_t c) {
  switch (c) {
    case '(':
      return ')';
    case '[':
      return ']';
    case '{':
      return '}';
    case '<':
      return '>';
    default:
      return c;
  }
}

// (f), (s:,:) and (l:10::0:). What is between the signs of an argument can have a `)`.
static bool flags(TSLexer *lexer) {
  next(lexer);

  while (!lexer->eof(lexer) && lexer->lookahead != ')') {
    int32_t flag = lexer->lookahead;
    int arguments = is_in(flag, "gIjsZ_") ? 1 : is_in(flag, "lr") ? 3 : 0;

    next(lexer);

    int32_t open = lexer->lookahead;

    for (int i = 0; i < arguments && lexer->lookahead == open && !is_letter(open) && open != ')'; i++) {
      next(lexer);

      while (!lexer->eof(lexer) && lexer->lookahead != other_half(open)) {
        if (lexer->lookahead == '$') {
          next(lexer);
          expansion(lexer);
        } else {
          next(lexer);
        }
      }

      next(lexer);
    }
  }

  next(lexer);
  lexer->mark_end(lexer);

  return found(lexer, FLAGS);
}

// (r), (ie) and (n:2:), what says how to look for a key
static bool has_flags(TSLexer *lexer) {
  if (lexer->lookahead != '(') {
    return false;
  }

  next(lexer);

  while (is_in(lexer->lookahead, "RIKbefiknprsw")) {
    next(lexer);
  }

  return !is_letter(lexer->lookahead) && !is_digit(lexer->lookahead);
}

// Whether what is up to the `]` can be a number: operands with operators between them. If not it is a key.
static bool is_arithmetic(TSLexer *lexer) {
  int depth = lexer->lookahead == '(';
  bool is_question = false;

  if (has_flags(lexer)) {
    return false;
  }

  for (;;) {
    while (is_blank(lexer->lookahead) || is_in(lexer->lookahead, "-+!~#")) {
      next(lexer);
    }

    int32_t c = lexer->lookahead;

    if (c == '(') {
      depth++;
      next(lexer);
      continue;
    }

    if (c == '$') {
      next(lexer);

      while (is_in(lexer->lookahead, "#+^=~")) {
        next(lexer);
      }

      if (is_in(lexer->lookahead, "?*@!$-") || is_digit(lexer->lookahead)) {
        next(lexer);
      } else {
        expansion(lexer);
      }
    } else if (is_letter(c) || is_digit(c)) {
      word(lexer);
    } else {
      return false;
    }

    // $a[1] and a(1)
    if (lexer->lookahead == '[') {
      next(lexer);
      balanced(lexer, '[', ']');
    } else if (lexer->lookahead == '(') {
      next(lexer);
      balanced(lexer, '(', ')');
    }

    in_line(lexer);

    while (lexer->lookahead == ')' && depth > 0) {
      depth--;
      next(lexer);
      in_line(lexer);
    }

    if (lexer->lookahead == ']') {
      return depth == 0;
    }

    int32_t sign = lexer->lookahead;

    if (!is_in(sign, "+-*/%,<>=!&|^?:") || (sign == ':' && !is_question)) {
      return false;
    }

    is_question |= sign == '?';
    next(lexer);

    if ((sign == '+' || sign == '-') && lexer->lookahead == sign) {
      next(lexer);
      in_line(lexer);

      return depth == 0 && lexer->lookahead == ']';
    }

    while (is_in(lexer->lookahead, "*<>=&|^")) {
      next(lexer);
    }
  }
}

// The `[` of `$a[1]` and of `$a[(r)b]`. The lexer can't come back, so which one it is is said before knowing if a `]` closes
// it: only a text that ends doesn't have it.
static bool subscript(TSLexer *lexer) {
  next(lexer);
  lexer->mark_end(lexer);

  return found(lexer, is_arithmetic(lexer) ? INDEX_OPEN : KEY_OPEN);
}

// $a:t and $a:s/b/c/
static bool modifier(TSLexer *lexer) {
  next(lexer);

  int32_t c = lexer->lookahead;

  if (is_in(c, "aAcelPqQrux&")) {
    next(lexer);
  } else if (c == 'h' || c == 't') {
    next(lexer);
    digits(lexer);
  } else {
    if (c == 'g') {
      next(lexer);
    }

    if (lexer->lookahead != 's') {
      return false;
    }

    next(lexer);

    int32_t sign = lexer->lookahead;

    if (is_letter(sign) || is_digit(sign) || is_in(sign, "\"'`$ \t\r\n") || lexer->eof(lexer)) {
      return false;
    }

    for (int i = 0; i < 2; i++) {
      next(lexer);

      while (lexer->lookahead != sign && !lexer->eof(lexer) && !is_in(lexer->lookahead, "\"'` \t\r\n)")) {
        next(lexer);
      }
    }

    if (lexer->lookahead == sign) {
      next(lexer);
    }
  }

  lexer->mark_end(lexer);

  return found(lexer, MODIFIER);
}

// $#a is how long $a is, and $# how many arguments there are
static bool length_sign(TSLexer *lexer) {
  next(lexer);
  lexer->mark_end(lexer);

  return (is_letter(lexer->lookahead) || is_digit(lexer->lookahead) || is_in(lexer->lookahead, "@*"))
    && found(lexer, LENGTH_SIGN);
}

static bool is_of_dialect(Scanner *scanner, TSLexer *lexer, const bool *valid, bool *is_found) {
  int32_t c = lexer->lookahead;

  if (c == '(' && valid[FLAGS]) {
    *is_found = flags(lexer);
  } else if (c == '(' && valid[ARRAY_OPEN]) {
    next(lexer);
    lexer->mark_end(lexer);
    *is_found = found(lexer, ARRAY_OPEN);
  } else if (c == '[' && valid[INDEX_OPEN]) {
    *is_found = subscript(lexer);
  } else if (c == '#' && valid[LENGTH_SIGN]) {
    *is_found = length_sign(lexer);
  } else if (c == ':' && valid[MODIFIER]) {
    *is_found = modifier(lexer) || (valid[CONCAT] && found(lexer, CONCAT));
  } else {
    return false;
  }

  return true;
}

static bool is_next_of_dialect(Scanner *scanner, TSLexer *lexer, const bool *valid, bool *is_found) {
  int32_t c = lexer->lookahead;

  if (c == '(' && (valid[GROUP_OPEN] || valid[CASE_OPEN])) {
    *is_found = group(lexer, valid);

    return true;
  }

  // The names of the variables are of the other shells too
  if ((valid[ASSIGNED] || valid[DECLARED]) && is_letter(c)) {
    return false;
  }

  if (valid[BRACED_NAME] || valid[BRACED_WORD]) {
    *is_found = !is_in(c, "$`<>|&;)\"'") && braced(scanner, lexer, valid);

    return *is_found || c == '{';
  }

  return false;
}

SHELL_SCANNER(zsh)
