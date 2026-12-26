// What a script of Vim 9 has that is not in one of before: https://vimhelp.org/vim9.txt.html

// The blocks go on from the ones of `BlockKind`, and all fit in the four bits that each has in the state.
enum {
  BLOCK_DEF = BLOCK_AUGROUP + 1,
  BLOCK_CLASS,
  BLOCK_INTERFACE,
  BLOCK_ENUM,
  BLOCK_BRACES,
};

static bool starts_statement(const bool *valid) {
  return valid[NAME_BASE] || valid[NAME_BASE + CLASS_VAR] || valid[ENUM_VALUE];
}

// After `abstract` a function has no body.
enum { CMD_FLAG_ABSTRACT = 32768 };

static bool is_one_of(int32_t c, const char *signs) { return c > 0 && c < 0x80 && strchr(signs, (int)c) != NULL; }

static bool is_word(int32_t c) { return is_alnum(c) || c == '_'; }

static void advance_blanks(TSLexer *lexer) {
  while (is_blank(lexer->lookahead)) {
    advance(lexer);
  }
}

static void advance_line(TSLexer *lexer) {
  while (!at_eol(lexer)) {
    advance(lexer);
  }
}

static bool found(TSLexer *lexer, unsigned symbol) {
  lexer->result_symbol = (TSSymbol)symbol;
  return true;
}

// The end of a line. An operator at the start of the next one goes on with it, as a `|` does, and so does any line that is
// still open: https://vimhelp.org/vim9.txt.html#vim9-line-continuation

static bool is_operator(TSLexer *lexer) {
  int32_t c = lexer->lookahead;
  advance(lexer);
  int32_t next = lexer->lookahead;

  switch (c) {
    case '*': case '/': case '%': case '?': case '<': case '>':
      return true;
    case '+':
      return next != '+';
    case '-':
      return next != '-';
    case '.':
      return next == '.' || is_alpha(next) || next == '_';
    case '&':
      return next == '&';
    case '=': case '!':
      return next == '=' || next == '~';
    case 'i':
      advance(lexer);
      if (next == 's' && lexer->lookahead == 'n') {
        advance(lexer);
        advance(lexer);
        advance(lexer);
      }
      return next == 's' && is_blank(lexer->lookahead);
    default:
      return false;
  }
}

static bool line_goes_on(TSLexer *lexer, const bool *valid) {
  int32_t c = lexer->lookahead;

  if (c == '|') {
    return true;
  }

  if (c == ':') {
    advance(lexer);
    return valid[TERNARY_COLON] && is_blank(lexer->lookahead);
  }

  return valid[ANY_OPERATOR] && is_operator(lexer);
}

static bool scan_line_break(Scanner *s, TSLexer *lexer, const bool *valid) {
  advance(lexer);
  lexer->mark_end(lexer);
  advance_blanks(lexer);

  // The grammar has the ones that a backslash goes on with, and the comments between them.
  if (lexer->lookahead == '\\') {
    return false;
  }

  if (lexer->lookahead == '#') {
    advance(lexer);
    if (lexer->lookahead == '\\') {
      return false;
    }
    advance_line(lexer);
  }

  if (!valid[NEWLINE]) {
    return found(lexer, LINE_JOIN);
  }

  while (lexer->lookahead == '\n' || lexer->lookahead == '#' || is_blank(lexer->lookahead)) {
    if (lexer->lookahead == '#') {
      advance_line(lexer);
    } else {
      advance(lexer);
    }
  }

  if (line_goes_on(lexer, valid)) {
    return found(lexer, LINE_JOIN);
  }

  reset_command(s);
  return found(lexer, NEWLINE);
}

// Signs that need what comes after them on the line

// Goes past names and types, up to the sign that closes the one before.
static bool skip_types(TSLexer *lexer) {
  unsigned depth = 1;

  while (depth > 0) {
    int32_t c = lexer->lookahead;

    if (c == '(' || c == '<') {
      depth++;
    } else if (c == ')' || c == '>') {
      depth--;
    } else if (c == '\n' ? !next_line_continues(lexer) : !is_word(c) && !is_blank(c) && !is_one_of(c, ",.:?")) {
      return false;
    }
    advance(lexer);
  }

  return true;
}

// The `(` of the parameters of a lambda, which has its `=>` on the same line.
static bool is_lambda(TSLexer *lexer) {
  if (!skip_types(lexer)) {
    return false;
  }

  while (is_word(lexer->lookahead) || is_blank(lexer->lookahead) || is_one_of(lexer->lookahead, ".:?<(\n")) {
    if (lexer->lookahead == '\n' && !next_line_continues(lexer)) {
      return false;
    }
    bool is_open = lexer->lookahead == '<' || lexer->lookahead == '(';
    advance(lexer);
    if (is_open && !skip_types(lexer)) {
      return false;
    }
  }

  if (lexer->lookahead != '=') {
    return false;
  }
  advance(lexer);
  return lexer->lookahead == '>';
}

// A `{` with nothing after it opens a block.
static bool is_block(TSLexer *lexer) {
  advance_blanks(lexer);
  return at_eol(lexer) || lexer->lookahead == '#';
}

static bool scan_sign(Scanner *s, TSLexer *lexer, const bool *valid, bool is_apart) {
  int32_t c = lexer->lookahead;

  advance(lexer);
  lexer->mark_end(lexer);

  if (c == '(') {
    return is_lambda(lexer) && found(lexer, PARAMETERS_OPEN);
  }

  if (c == '<') {
    return !is_apart && skip_types(lexer) && found(lexer, TYPES_OPEN);
  }

  // The name of a member, which can be on the line below the object.
  if (c == '.') {
    return is_word(lexer->lookahead) && found(lexer, FIELD_DOT);
  }

  if (c == ':') {
    return found(lexer, TERNARY_COLON);
  }

  if (is_block(lexer) && s->block_depth < BLOCK_MAX) {
    s->blocks[s->block_depth++] = BLOCK_BRACES;
    return found(lexer, BLOCK_OPEN);
  }

  // The text of `:command`
  if (valid[ARG_LINE]) {
    scan_raw(s, lexer, false, false);
    s->arg_started = true;
    return found(lexer, ARG_LINE);
  }

  return false;
}

static bool is_scanned_sign(int32_t c, const bool *valid) {
  switch (c) {
    case '{': return valid[BLOCK_OPEN];
    case '(': return valid[PARAMETERS_OPEN];
    case '<': return valid[TYPES_OPEN];
    case '.': return valid[FIELD_DOT];
    case ':': return valid[TERNARY_COLON];
    default: return false;
  }
}

// Statements

static bool is_called_below(TSLexer *lexer) {
  while (lexer->lookahead == '\n' || lexer->lookahead == '#' || is_blank(lexer->lookahead)) {
    if (lexer->lookahead == '#') {
      advance_line(lexer);
    } else {
      advance(lexer);
    }
  }
  if (lexer->lookahead != '-') {
    return false;
  }
  advance(lexer);
  return lexer->lookahead == '>';
}

// Whether the word before is the start of an expression, as a name that something is given to or a function that is called.
// See `find_ex_command()` of Vim.
static bool is_in_expression(TSLexer *lexer, bool is_command) {
  switch (lexer->lookahead) {
    case '(': case '[':
      return true;
    case '<':
      advance(lexer);
      return skip_types(lexer) && lexer->lookahead == '(';
    case '.':
      advance(lexer);
      return is_alpha(lexer->lookahead) || lexer->lookahead == '_';
  }

  bool is_apart = is_blank(lexer->lookahead);
  advance_blanks(lexer);

  if (at_eol(lexer) || lexer->lookahead == '#') {
    return !is_command || is_called_below(lexer);
  }

  int32_t c = lexer->lookahead;
  advance(lexer);

  if (c == '-' && lexer->lookahead == '>') {
    return true;
  }

  if (!is_apart) {
    return false;
  }

  if (c == '=') {
    return at_eol(lexer) || is_blank(lexer->lookahead) || lexer->lookahead == '<';
  }

  if (c == '.' && lexer->lookahead == '.') {
    advance(lexer);
  }

  return strchr("+-*/%.", (int)c) != NULL && lexer->lookahead == '=';
}

static uint8_t opened_by(uint8_t cls) {
  switch (cls) {
    case CLASS_DEF: return BLOCK_DEF;
    case CLASS_CLASS: return BLOCK_CLASS;
    case CLASS_INTERFACE: return BLOCK_INTERFACE;
    case CLASS_ENUM: return BLOCK_ENUM;
    default: return BLOCK_NONE;
  }
}

static uint8_t closed_by(uint8_t cls) {
  switch (cls) {
    case CLASS_ENDDEF: return BLOCK_DEF;
    case CLASS_ENDCLASS: return BLOCK_CLASS;
    case CLASS_ENDINTERFACE: return BLOCK_INTERFACE;
    case CLASS_ENDENUM: return BLOCK_ENUM;
    default: return BLOCK_NONE;
  }
}

static bool is_open(const Scanner *s, uint8_t kind) {
  for (unsigned i = 0; i < s->block_depth; i++) {
    if (s->blocks[i] == kind) {
      return true;
    }
  }
  return false;
}

// Closes the block of this kind, or the ones inside of it first, each with an empty token.
static bool close_block(Scanner *s, TSLexer *lexer, const bool *valid, uint8_t kind, unsigned symbol) {
  if (!is_open(s, kind)) {
    return false;
  }

  if (s->blocks[s->block_depth - 1] == kind) {
    lexer->mark_end(lexer);
    s->block_depth--;
    reset_command(s);
    return valid[symbol] && found(lexer, symbol);
  }

  s->block_depth--;
  s->pending_end = true;
  return valid[IMPLICIT_END] && found(lexer, IMPLICIT_END);
}

static const VimCommand *command_of(const char *word, unsigned len) {
  if (len > WORD_MAX) {
    return NULL;
  }

  const VimCommand *command = find_vim_only_command(word, len);
  if (command == NULL || command->len != len) {
    command = is_lower(word[0]) ? find_modifier(word, len) : NULL;
  }
  if (command == NULL) {
    command = find_command(word, len);
  }

  // There is no short form of these: `end` is a name, and `final` is no `finally`.
  bool is_whole = command != NULL && (command->len == len || command->cls == CLASS_AUGROUP ||
                                      command->cls == CLASS_FUNCTION || block_kind(command->cls) == BLOCK_NONE);
  return is_whole ? command : NULL;
}

// `g:name` has a scope, and the parameter `g: number` has none.
static const char SCOPES[] = "bwtglsv";

static bool ends_scope(TSLexer *lexer) {
  if (lexer->lookahead != ':') {
    return false;
  }
  advance(lexer);
  lexer->mark_end(lexer);
  return !at_eol(lexer) && !is_blank(lexer->lookahead);
}

static bool scan_scope(TSLexer *lexer) {
  advance(lexer);
  return ends_scope(lexer) && found(lexer, SCOPE);
}

// The commands that a script can't say, or not without a colon, so that they can be names:
// https://vimhelp.org/vim9.txt.html#E1100
static bool is_a_name(const VimCommand *command) {
  return command->cls == CLASS_TEXT || strcmp(command->name, "k") == 0 || strcmp(command->name, "t") == 0 ||
         strcmp(command->name, "xit") == 0;
}

static bool scan_word(Scanner *s, TSLexer *lexer, const bool *valid, bool has_colon) {
  char word[WORD_MAX + 8] = {0};
  unsigned len = 0;
  int32_t first = lexer->lookahead;

  // The implicit end of a block is an empty token.
  lexer->mark_end(lexer);

  while (is_word(lexer->lookahead) || (lexer->lookahead == '#' && len > 1)) {
    if (len < WORD_MAX) {
      word[len] = (char)lexer->lookahead;
    }
    len++;
    advance(lexer);
  }

  if (len == 1 && lexer->lookahead == ':' && !has_colon && is_one_of(first, SCOPES)) {
    return ends_scope(lexer) && found(lexer, SCOPE);
  }

  if (valid[AU_OPTION] && strcmp(word, "nested") == 0) {
    lexer->mark_end(lexer);
    return found(lexer, AU_OPTION);
  }

  const VimCommand *command = command_of(word, len);

  if (command != NULL && !has_colon && is_a_name(command)) {
    return false;
  }

  uint8_t cls = command != NULL ? command->cls : is_upper(first) ? CLASS_USER : CLASS_UNKNOWN;
  uint16_t flags = command != NULL ? command->flags : cls == CLASS_USER ? CMD_FLAG_BANG : 0;

  if (cls == CLASS_LET && first == 'c') {
    cls = CLASS_VAR;
  }

  if (closed_by(cls) != BLOCK_NONE) {
    return close_block(s, lexer, valid, closed_by(cls), NAME_BASE + cls);
  }

  if (cls != CLASS_FUNCTION && block_kind(cls) != BLOCK_NONE) {
    int result = scan_block_command(s, lexer, valid, cls);
    if (result == IMPLICIT_END_FOUND) {
      return found(lexer, IMPLICIT_END);
    }
    begin_command(s, flags);
    return valid[NAME_BASE + result] && found(lexer, NAME_BASE + result);
  }

  lexer->mark_end(lexer);

  if (valid[ENUM_VALUE] && cls != CLASS_VAR && cls != CLASS_DEF && cls != CLASS_MEMBER && cls != CLASS_ABSTRACT) {
    return found(lexer, ENUM_VALUE);
  }

  if (cls == CLASS_FUNCTION && valid[LEGACY_FUNCTION] && is_blank(lexer->lookahead) && has_parameters(lexer)) {
    consume_function(lexer, &FUNCTION_OF_BEFORE);
    reset_command(s);
    return found(lexer, LEGACY_FUNCTION);
  }

  // Without parameters both show the functions there are.
  if (cls == CLASS_FUNCTION || (cls == CLASS_DEF && !has_parameters(lexer))) {
    cls = CLASS_BAR_COMMENT;
  } else if (cls != CLASS_DEF && !has_colon && is_in_expression(lexer, command != NULL || is_upper(first))) {
    return false;
  }

  bool is_in_interface = s->block_depth > 0 && s->blocks[s->block_depth - 1] == BLOCK_INTERFACE;
  bool is_signature = cls == CLASS_DEF && (is_in_interface || (s->flags & CMD_FLAG_ABSTRACT) != 0);
  unsigned symbol = is_signature ? NAME_SIGNATURE : NAME_BASE + cls;

  if (!valid[symbol]) {
    return false;
  }

  if (opened_by(cls) != BLOCK_NONE && !is_signature) {
    if (s->block_depth == BLOCK_MAX) {
      return false;
    }
    s->blocks[s->block_depth++] = opened_by(cls);
  }

  begin_command(s, cls == CLASS_ABSTRACT ? CMD_FLAG_ABSTRACT : flags);
  s->trim = cls == CLASS_TEXT;
  s->no_comment = cls == CLASS_MAP || cls == CLASS_MENU;
  return found(lexer, symbol);
}

// A text in quotes that something is done with, or a comment of before the `vim9script` of the file.
static bool scan_quoted_statement(TSLexer *lexer) {
  advance(lexer);

  if (consume_closed_string(lexer, '"')) {
    lexer->mark_end(lexer);
    advance_blanks(lexer);
    if (lexer->lookahead == '-' || lexer->lookahead == '[' || lexer->lookahead == '.') {
      return found(lexer, STRING);
    }
  }

  consume_line(lexer);
  return found(lexer, COMMENT);
}

// Without a colon these start an expression: https://vimhelp.org/vim9.txt.html#vim9-gotchas
static bool starts_expression(int32_t c) {
  return is_digit(c) || (c > 0 && c < 0x80 && strchr("([{<'$@&+-", (int)c) != NULL);
}

static bool scan_statement(Scanner *s, TSLexer *lexer, const bool *valid, bool has_colon) {
  int32_t c = lexer->lookahead;

  // After a range there is always a command.
  has_colon = has_colon || !valid[RANGE];

  if (is_alpha(c)) {
    return scan_word(s, lexer, valid, has_colon);
  }

  if (c == '}') {
    lexer->mark_end(lexer);
    if (s->block_depth > 0 && s->blocks[s->block_depth - 1] == BLOCK_BRACES) {
      advance(lexer);
    }
    return close_block(s, lexer, valid, BLOCK_BRACES, BLOCK_CLOSE);
  }

  if (c == '"' && !has_colon) {
    return scan_quoted_statement(lexer);
  }

  if (c == '|' || c == '_' || (!has_colon && starts_expression(c))) {
    return false;
  }

  if (valid[RANGE] && is_range_start(c)) {
    return scan_range(lexer) && found(lexer, RANGE);
  }

  return scan_command_name(s, lexer, valid);
}
