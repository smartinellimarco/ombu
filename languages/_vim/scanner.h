// The commands that Vim has and Neovim does not, from its `src/ex_cmds.h`. A word that starts one of Neovim's is that one,
// as in the table of Vim, where they come after.

static const VimCommand vim_only_commands[] = {
  {"abstract", 8, 2, CLASS_ABSTRACT, 0},
  {"behave", 6, 2, CLASS_BAR_COMMENT, CMD_FLAG_BANG},
  {"class", 5, 4, CLASS_CLASS, 0},
  {"clipreset", 9, 4, CLASS_BAR_COMMENT, 0},
  {"cscope", 6, 2, CLASS_LINE, CMD_FLAG_XFILE},
  {"cstag", 5, 3, CLASS_BAR_COMMENT, CMD_FLAG_BANG},
  {"def", 3, 3, CLASS_DEF, CMD_FLAG_BANG},
  {"defcompile", 10, 4, CLASS_BAR_COMMENT, 0},
  {"disassemble", 11, 4, CLASS_BAR_COMMENT, CMD_FLAG_BANG},
  {"echoconsole", 11, 5, CLASS_EXPR_LIST, 0},
  {"echowindow", 10, 5, CLASS_EXPR_LIST, 0},
  {"endclass", 8, 4, CLASS_ENDCLASS, 0},
  {"enddef", 6, 4, CLASS_ENDDEF, 0},
  {"endenum", 7, 4, CLASS_ENDENUM, 0},
  {"endinterface", 12, 5, CLASS_ENDINTERFACE, 0},
  {"enum", 4, 3, CLASS_ENUM, 0},
  {"export", 6, 3, CLASS_EXPORT, 0},
  {"final", 5, 5, CLASS_VAR, 0},
  {"fixdel", 6, 3, CLASS_BAR_COMMENT, 0},
  {"hardcopy", 8, 2, CLASS_BAR_COMMENT, CMD_FLAG_BANG},
  {"helpfind", 8, 5, CLASS_LINE, 0},
  {"import", 6, 3, CLASS_IMPORT, 0},
  {"interface", 9, 4, CLASS_INTERFACE, 0},
  {"lcscope", 7, 3, CLASS_LINE, CMD_FLAG_XFILE},
  {"legacy", 6, 3, CLASS_LEGACY, 0},
  {"nbclose", 7, 3, CLASS_BAR_COMMENT, 0},
  {"nbkey", 5, 2, CLASS_LINE, 0},
  {"nbstart", 7, 3, CLASS_BAR_COMMENT, 0},
  {"open", 4, 1, CLASS_LINE, CMD_FLAG_BANG},
  {"promptfind", 10, 3, CLASS_LINE, 0},
  {"promptrepl", 10, 7, CLASS_LINE, 0},
  {"public", 6, 3, CLASS_MEMBER, 0},
  {"redrawtabpanel", 14, 11, CLASS_BAR_COMMENT, 0},
  {"scriptversion", 13, 7, CLASS_BAR_COMMENT, 0},
  {"scscope", 7, 3, CLASS_LINE, 0},
  {"shell", 5, 2, CLASS_BAR_COMMENT, 0},
  {"smile", 5, 3, CLASS_BAR_COMMENT, 0},
  {"static", 6, 4, CLASS_MEMBER, 0},
  {"tearoff", 7, 2, CLASS_BAR, 0},
  {"type", 4, 2, CLASS_TYPE, 0},
  {"var", 3, 2, CLASS_VAR, 0},
  {"vim9cmd", 7, 4, CLASS_VIM9, 0},
  {"vim9script", 10, 5, CLASS_BAR_COMMENT, 0},
  {"wlrestore", 9, 3, CLASS_BAR_COMMENT, CMD_FLAG_BANG},
  {"xrestore", 8, 2, CLASS_BAR_COMMENT, 0},
  {"Print", 5, 1, CLASS_BAR_COMMENT, 0},
  {"X", 1, 1, CLASS_BAR_COMMENT, 0},
};

static const char *const vim_only_events[] = {
  "keyinputpre", "safestateagain", "sigusr1", "terminalopen", "terminalwinopen", "termresponseall",
};

static bool next_line_continues(TSLexer *lexer);

static const VimCommand *find_vim_only_command(const char *word, unsigned len) {
  for (unsigned i = 0; i < sizeof(vim_only_commands) / sizeof(vim_only_commands[0]); i++) {
    const VimCommand *command = &vim_only_commands[i];

    if (len >= command->minlen && len <= command->len && has_prefix(command->name, word, len)) {
      return command;
    }
  }

  return NULL;
}

static bool is_vim_only_event(const char *name, unsigned len) {
  for (unsigned i = 0; i < sizeof(vim_only_events) / sizeof(vim_only_events[0]); i++) {
    const char *event = vim_only_events[i];

    if (strlen(event) == len && has_prefix(event, name, len)) {
      return true;
    }
  }

  return false;
}

// The parts of a script that are in the other language are one token each, which the grammar of that one reads.

typedef struct {
  const char *opens;
  unsigned opens_from;  // the shortest form of it
  const char *closes;
  unsigned closes_from;
} FunctionWords;

static const FunctionWords VIM9_FUNCTION = {"def", 3, "enddef", 6};
static const FunctionWords FUNCTION_OF_BEFORE = {"function", 2, "endfunction", 4};

// Up to the end of the line. Says the end marker of the heredoc that it opens, in a hash, or 0.
static uint64_t consume_line_of_function(TSLexer *lexer) {
  static const char sign[] = "=<<";
  unsigned found = 0;

  while (!at_eol(lexer) && found < 3) {
    found = lexer->lookahead == sign[found] ? found + 1 : lexer->lookahead == '=' ? 1 : 0;
    lexer->advance(lexer, false);
  }

  uint64_t marker = 0;
  while (!at_eol(lexer)) {
    uint64_t word = FNV_OFFSET;
    while (is_blank(lexer->lookahead)) {
      lexer->advance(lexer, false);
    }
    while (!at_eol(lexer) && !is_blank(lexer->lookahead)) {
      word = hash_char(word, lexer->lookahead);
      lexer->advance(lexer, false);
    }
    marker = found == 3 && word != FNV_OFFSET ? word : marker;
  }

  return marker;
}

// Whether there is a `(` on the rest of the line: without parameters, `:function` and `:def` show the functions there are.
static bool has_parameters(TSLexer *lexer) {
  while (!at_eol(lexer) && lexer->lookahead != '(') {
    if (lexer->lookahead == '|' || lexer->lookahead == '"' || lexer->lookahead == '/') {
      return false;
    }
    lexer->advance(lexer, false);
  }
  return !at_eol(lexer);
}

// Up to the word that closes the function.
static void consume_function(TSLexer *lexer, const FunctionWords *words) {
  uint64_t marker = consume_line_of_function(lexer);

  for (unsigned depth = 1; depth > 0;) {
    lexer->mark_end(lexer);
    if (at_eof(lexer)) {
      return;
    }
    lexer->advance(lexer, false);
    while (is_blank(lexer->lookahead)) {
      lexer->advance(lexer, false);
    }

    char word[12] = {0};
    unsigned len = 0;
    uint64_t hash = FNV_OFFSET;
    while (is_alpha(lexer->lookahead)) {
      if (len < sizeof(word) - 1) {
        word[len] = (char)lexer->lookahead;
      }
      len++;
      hash = hash_char(hash, lexer->lookahead);
      lexer->advance(lexer, false);
    }

    if (marker != 0) {
      while (!at_eol(lexer)) {
        hash = hash_char(hash, lexer->lookahead);
        lexer->advance(lexer, false);
      }
      marker = hash == marker ? 0 : marker;
      continue;
    }

    // `enddef: 1` is of a dictionary.
    bool is_word = at_eol(lexer) || is_blank(lexer->lookahead) || lexer->lookahead == '|' || lexer->lookahead == '!';

    if (is_word && len >= words->closes_from && len <= strlen(words->closes) && has_prefix(words->closes, word, len)) {
      depth--;
    } else if (is_word && len >= words->opens_from && len <= strlen(words->opens) &&
               has_prefix(words->opens, word, len) && has_parameters(lexer)) {
      depth++;
    }

    if (depth > 0) {
      marker = consume_line_of_function(lexer);
    }
  }

  lexer->mark_end(lexer);
  while (!at_eol(lexer) && lexer->lookahead != '|') {
    if (!is_blank(lexer->lookahead)) {
      consume_line(lexer);
    } else {
      lexer->advance(lexer, false);
    }
  }
}

// A comment, with the lines that a backslash goes on with.
static void consume_comment(TSLexer *lexer) {
  do {
    consume_line(lexer);
  } while (next_line_continues(lexer));
}

// A block of a command, which is of Vim 9 in any script: from the `{` that ends a line to the `}` that starts one.
static bool consume_block(TSLexer *lexer) {
  lexer->advance(lexer, false);
  while (is_blank(lexer->lookahead)) {
    lexer->advance(lexer, false);
  }
  if (lexer->lookahead != '\n') {
    return false;
  }

  for (unsigned depth = 1; depth > 0;) {
    lexer->mark_end(lexer);
    if (at_eof(lexer)) {
      return true;
    }
    lexer->advance(lexer, false);
    while (is_blank(lexer->lookahead)) {
      lexer->advance(lexer, false);
    }
    if (lexer->lookahead == '}') {
      lexer->advance(lexer, false);
      lexer->mark_end(lexer);
      depth--;
    }
    int32_t last = 0;
    while (depth > 0 && !at_eol(lexer)) {
      last = is_blank(lexer->lookahead) ? last : lexer->lookahead;
      lexer->advance(lexer, false);
    }
    depth += last == '{';
  }

  return true;
}
