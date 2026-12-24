#include "tree_sitter/alloc.h"
#include "tree_sitter/array.h"
#include "tree_sitter/parser.h"

#include <string.h>

enum Token {
  NEWLINE,
  INDENT,
  DEDENT,
  APPLY,
  APPLY_TYPE,
  CONSTRAINT,
  HEADER_END,
  ELSE_IF,
  TYPE_COMMA,
  TIGHT_MINUS,
  RECOVERING,
};

typedef Array(uint16_t) Indents;

enum Rest { NOTHING, BRANCH, DECLARATION };

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r' || c == '\f'; }

static bool is_letter(int32_t c) { return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c == '_' || c > 127; }

static bool is_digit(int32_t c) { return c >= '0' && c <= '9'; }

// The word that comes, and nothing when it is too long to be one of the language.
static void read_word(TSLexer *lexer, char word[12]) {
  unsigned length = 0;

  while (is_letter(lexer->lookahead) || is_digit(lexer->lookahead) || lexer->lookahead == '!') {
    if (length < 11) {
      word[length] = (char)lexer->lookahead;
    }

    length++;
    lexer->advance(lexer, false);
  }

  word[length < 12 ? length : 0] = 0;
}

static bool is_keyword(const char *word) {
  static const char *const WORDS[] = {
      "and",   "as",    "break",    "crash",   "dbg",      "else",    "expect", "exposes",  "exposing", "for",
      "has",   "if",    "implements", "import", "imports", "in",      "is",     "match",    "or",       "packages",
      "provides", "requires", "return", "then", "to",      "var",     "when",   "where",    "while",
  };

  for (unsigned i = 0; i < sizeof WORDS / sizeof *WORDS; i++) {
    if (strcmp(word, WORDS[i]) == 0) {
      return true;
    }
  }

  return false;
}

// if f a then
static bool has_header_word(TSLexer *lexer) {
  while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
    if (!is_letter(lexer->lookahead)) {
      lexer->advance(lexer, false);
      continue;
    }

    char word[12];

    read_word(lexer, word);

    if (strcmp(word, "then") == 0 || strcmp(word, "is") == 0) {
      return true;
    }
  }

  return false;
}

// a.Showable : where [a.show : a -> Str]
static bool scan_constraint(TSLexer *lexer) {
  while (is_letter(lexer->lookahead) || is_digit(lexer->lookahead)) {
    lexer->advance(lexer, false);
  }

  if (lexer->lookahead != '.') {
    return false;
  }

  lexer->advance(lexer, false);

  return lexer->lookahead >= 'A' && lexer->lookahead <= 'Z';
}

static void skip_quoted(TSLexer *lexer, int32_t quote) {
  while (!lexer->eof(lexer) && lexer->lookahead != '\n' && lexer->lookahead != quote) {
    if (lexer->lookahead == '\\') {
      lexer->advance(lexer, false);
    }

    lexer->advance(lexer, false);
  }

  if (lexer->lookahead == quote) {
    lexer->advance(lexer, false);
  }
}

// What the rest of the line says it is, out of its brackets: `=>` starts a branch in `{ A => b C => d }`, and `:` and
// `=` a declaration.
static enum Rest read_rest(TSLexer *lexer) {
  unsigned depth = 0;
  int32_t before = ' ';

  while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
    int32_t c = lexer->lookahead;

    lexer->advance(lexer, false);

    if (c == '"' || c == '\'') {
      skip_quoted(lexer, c);
    } else if (c == '(' || c == '[' || c == '{') {
      depth++;
    } else if (depth > 0) {
      depth -= c == ')' || c == ']' || c == '}';
    } else if (c == ')' || c == ']' || c == '}' || c == ',') {
      return NOTHING;
    } else if (c == '=' && lexer->lookahead == '>') {
      return BRANCH;
    } else if (c == ':' || (c == '=' && lexer->lookahead != '=' && strchr("=<>!", (char)before) == NULL)) {
      return DECLARATION;
    }

    before = c > 127 ? 'a' : c;
  }

  return NOTHING;
}

// The argument of `f a`, and the one of the type `List a`, that can go in a line below. A statement that starts with
// `A b` is a type when it ends up being a declaration.
static bool scan_apply(TSLexer *lexer, const bool *valid, bool has_line) {
  bool is_type = valid[APPLY_TYPE];
  int32_t first = lexer->lookahead;

  if (is_letter(first)) {
    char word[12];

    read_word(lexer, word);

    if (is_keyword(word)) {
      return false;
    }

    while (lexer->lookahead == '.') {
      lexer->advance(lexer, false);
      read_word(lexer, word);
    }

    if (has_line && lexer->lookahead == '(') {
      return false;
    }
  } else if (first == '.') {
    lexer->advance(lexer, false);
    is_type = false;

    if (!is_letter(lexer->lookahead)) {
      return false;
    }
  } else if (is_digit(first) || (first > 0 && first <= 127 && strchr("\"'\\@$", (char)first) != NULL)) {
    is_type = false;
  } else if (first == '*') {
    lexer->result_symbol = APPLY_TYPE;
    return is_type && !valid[APPLY];
  } else if (first == 0 || first > 127 || strchr("([{", (char)first) == NULL) {
    return false;
  }

  if (valid[HEADER_END] && !is_type) {
    return has_header_word(lexer);
  }

  enum Rest rest = read_rest(lexer);

  if (valid[APPLY] && !has_line && !(is_type && rest == DECLARATION)) {
    return rest != BRANCH;
  }

  lexer->result_symbol = APPLY_TYPE;

  return is_type && !(has_line && rest == DECLARATION);
}

static bool scan_else_if(TSLexer *lexer) {
  char word[12];

  read_word(lexer, word);

  if (strcmp(word, "else") != 0) {
    return false;
  }

  while (is_blank(lexer->lookahead) || lexer->lookahead == '\n') {
    lexer->advance(lexer, false);
  }

  read_word(lexer, word);
  lexer->mark_end(lexer);

  return strcmp(word, "if") == 0;
}

// The `,` of `{ f : Str, I64 -> Bool }`, with an arrow before the next field.
static bool scan_type_comma(TSLexer *lexer) {
  unsigned depth = 0;

  lexer->advance(lexer, false);
  lexer->mark_end(lexer);

  while (!lexer->eof(lexer)) {
    int32_t c = lexer->lookahead;

    lexer->advance(lexer, false);

    if (c == '#') {
      while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
        lexer->advance(lexer, false);
      }
    } else if (c == '(' || c == '[' || c == '{') {
      depth++;
    } else if (depth > 0) {
      depth -= c == ')' || c == ']' || c == '}';
    } else if (c == ')' || c == ']' || c == '}' || c == ':') {
      return false;
    } else if ((c == '-' || c == '=') && lexer->lookahead == '>') {
      return true;
    }
  }

  return false;
}

bool tree_sitter_roc_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  Indents *indents = payload;

  if (valid[RECOVERING]) {
    return false;
  }

  lexer->mark_end(lexer);

  if (valid[NEWLINE]) {
    lexer->result_symbol = NEWLINE;

    return lexer->lookahead == '\n' || lexer->lookahead == '\r' || lexer->eof(lexer);
  }

  if (valid[TIGHT_MINUS] && lexer->lookahead == '-') {
    lexer->advance(lexer, false);
    lexer->mark_end(lexer);
    lexer->result_symbol = TIGHT_MINUS;

    return is_digit(lexer->lookahead);
  }

  bool has_space = is_blank(lexer->lookahead);
  bool has_line = lexer->eof(lexer);
  uint16_t column = 0;

  while (!lexer->eof(lexer)) {
    if (lexer->lookahead == '\n') {
      has_line = true;
      column = 0;
    } else if (is_blank(lexer->lookahead)) {
      column += lexer->lookahead == '\t' ? 4 : 1;
    } else if (lexer->lookahead == '#' && has_line) {
      while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
        lexer->advance(lexer, true);
      }

      continue;
    } else {
      break;
    }

    lexer->advance(lexer, true);
  }

  if (lexer->eof(lexer)) {
    has_line = true;
    column = 0;
  }

  uint16_t around = indents->size > 0 ? *array_back(indents) : 0;
  int32_t c = lexer->lookahead;

  if (valid[INDENT] && has_line && column > around) {
    array_push(indents, column);
    lexer->result_symbol = INDENT;

    return true;
  }

  if (valid[DEDENT] && indents->size > 0 &&
      ((has_line && column < around) || c == ')' || c == ']' || c == '}' || c == ',')) {
    array_pop(indents);
    lexer->result_symbol = DEDENT;

    return true;
  }

  if (valid[ELSE_IF] && c == 'e') {
    lexer->result_symbol = ELSE_IF;

    return scan_else_if(lexer);
  }

  if (valid[TYPE_COMMA] && c == ',') {
    lexer->result_symbol = TYPE_COMMA;

    return scan_type_comma(lexer);
  }

  if (has_line ? valid[APPLY_TYPE] && column > around : has_space && (valid[APPLY] || valid[APPLY_TYPE])) {
    lexer->result_symbol = APPLY;

    return scan_apply(lexer, valid, has_line);
  }

  if (valid[CONSTRAINT] && c >= 'a' && c <= 'z') {
    lexer->result_symbol = CONSTRAINT;

    return scan_constraint(lexer);
  }

  return false;
}

void *tree_sitter_roc_external_scanner_create(void) { return ts_calloc(1, sizeof(Indents)); }

void tree_sitter_roc_external_scanner_destroy(void *payload) {
  array_delete((Indents *)payload);
  ts_free(payload);
}

unsigned tree_sitter_roc_external_scanner_serialize(void *payload, char *buffer) {
  Indents *indents = payload;
  unsigned size = indents->size * sizeof(uint16_t);

  if (size > TREE_SITTER_SERIALIZATION_BUFFER_SIZE) {
    return 0;
  }

  if (size > 0) {
    memcpy(buffer, indents->contents, size);
  }

  return size;
}

void tree_sitter_roc_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
  Indents *indents = payload;

  array_clear(indents);

  if (length > 0) {
    array_reserve(indents, length / sizeof(uint16_t));
    memcpy(indents->contents, buffer, length);
    indents->size = length / sizeof(uint16_t);
  }
}
