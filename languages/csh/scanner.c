#include "tree_sitter/alloc.h"
#include "tree_sitter/parser.h"

#include <string.h>
#include <wctype.h>

enum { START, OPEN, TEXT, END, COMMAND, NEXT_COMMAND, COMMAND_END, RECOVERING };

#define LONGEST 250

// The word that ends the text that comes after this line, and whether it was quoted: then the text has
// nothing in it.
typedef struct {
  unsigned char in_command, raw, size;
  char word[LONGEST];
} Heredoc;

void *tree_sitter_csh_external_scanner_create(void) { return ts_calloc(1, sizeof(Heredoc)); }

void tree_sitter_csh_external_scanner_destroy(void *it) { ts_free(it); }

unsigned tree_sitter_csh_external_scanner_serialize(void *it, char *out) {
  Heredoc *h = it;

  out[0] = (char)h->in_command;
  out[1] = (char)h->raw;
  out[2] = (char)h->size;
  memcpy(out + 3, h->word, h->size);

  return 3 + h->size;
}

void tree_sitter_csh_external_scanner_deserialize(void *it, const char *in, unsigned size) {
  Heredoc *h = it;

  h->in_command = 0;
  h->raw = 0;
  h->size = 0;

  if (size > 2) {
    h->in_command = (unsigned char)in[0];
    h->raw = (unsigned char)in[1];
    h->size = (unsigned char)in[2];
    memcpy(h->word, in + 3, h->size);
  }
}

static bool is_of_word(int32_t c) { return c && !iswspace(c) && !strchr(";&|<>()", c < 128 ? (int)c : 'a'); }

// Blanks, and the ends of the lines that go on.
static bool skip_blanks(TSLexer *lexer) {
  while (lexer->lookahead == ' ' || lexer->lookahead == '\t' || lexer->lookahead == '\r' || lexer->lookahead == '\\') {
    bool goes_on = lexer->lookahead == '\\';

    lexer->advance(lexer, true);
    if (goes_on && lexer->lookahead == '\r') lexer->advance(lexer, true);
    if (goes_on && lexer->lookahead != '\n') return false;
    if (goes_on) lexer->advance(lexer, true);
  }

  return true;
}

static bool start(Heredoc *h, TSLexer *lexer) {
  if (!skip_blanks(lexer)) return false;

  h->raw = 0;
  h->size = 0;

  while (is_of_word(lexer->lookahead) && h->size < LONGEST) {
    int32_t c = lexer->lookahead;

    if (c == '\'' || c == '"' || c == '\\') h->raw = 1;
    else h->word[h->size++] = (char)c;

    lexer->advance(lexer, false);
  }

  lexer->result_symbol = START;

  return h->size > 0;
}

// Whether the line is the word, and only it.
static bool ends(Heredoc *h, TSLexer *lexer) {
  for (int i = 0; i < h->size; i++) {
    if ((char)lexer->lookahead != h->word[i]) return false;
    lexer->advance(lexer, false);
  }

  return lexer->eof(lexer) || lexer->lookahead == '\n' || lexer->lookahead == '\r';
}

static bool body(Heredoc *h, TSLexer *lexer) {
  bool any = false;

  lexer->mark_end(lexer);

  while (!lexer->eof(lexer)) {
    if (lexer->get_column(lexer) == 0 && ends(h, lexer)) {
      if (any) {
        lexer->result_symbol = TEXT;
        return true;
      }

      lexer->mark_end(lexer);
      lexer->result_symbol = END;
      h->size = 0;
      return true;
    }

    if (!h->raw) return false;

    while (!lexer->eof(lexer) && lexer->lookahead != '\n') lexer->advance(lexer, false);
    if (!lexer->eof(lexer)) lexer->advance(lexer, false);

    lexer->mark_end(lexer);
    any = true;
  }

  lexer->result_symbol = any ? TEXT : END;
  if (!any) h->size = 0;

  return true;
}

// A command has no other inside, so the second ` always closes.
static bool command(Heredoc *h, TSLexer *lexer, const bool *valid, bool is_next) {
  bool can_open = !h->in_command && (valid[COMMAND] || (is_next && valid[NEXT_COMMAND]));
  bool can_close = h->in_command && valid[COMMAND_END];

  if (!can_open && !can_close) return false;

  lexer->advance(lexer, false);
  lexer->mark_end(lexer);
  lexer->result_symbol = can_close ? COMMAND_END : is_next && valid[NEXT_COMMAND] ? NEXT_COMMAND : COMMAND;
  h->in_command = !h->in_command;

  return true;
}

bool tree_sitter_csh_external_scanner_scan(void *it, TSLexer *lexer, const bool *valid) {
  Heredoc *h = it;

  if (valid[RECOVERING]) return false;
  if (valid[START]) return start(h, lexer);
  if (valid[END] && body(h, lexer)) return true;
  if (lexer->lookahead == '`' && command(h, lexer, valid, true)) return true;
  if (!valid[OPEN] && !valid[COMMAND] && !valid[COMMAND_END]) return false;

  if (!skip_blanks(lexer)) return false;

  if (lexer->lookahead == '`') return command(h, lexer, valid, false);

  if (valid[OPEN] && h->size > 0 && lexer->lookahead == '\n') {
    lexer->advance(lexer, true);
    lexer->mark_end(lexer);
    lexer->result_symbol = OPEN;

    return true;
  }

  return false;
}
