#include "tree_sitter/parser.h"

// What is of LaTeX and what is of R: a chunk begins in a line of its own and goes to the line with an @,
// or to the next chunk.

enum TokenType {
    LATEX,
    CODE,
    CHUNK_START,
    CHUNK_END,
};

static void advance(TSLexer *lexer) { lexer->advance(lexer, false); }

static bool is_blank(int32_t character) { return character == ' ' || character == '\t'; }

static bool is_line_end(TSLexer *lexer) { return lexer->lookahead == '\n' || lexer->eof(lexer); }

static void to_line_end(TSLexer *lexer) {
    while (!is_line_end(lexer)) {
        advance(lexer);
    }
}

// <<label>>=, once the blanks are behind
static bool scan_chunk_start(TSLexer *lexer, bool mark) {
    for (int count = 0; count < 2; count++) {
        if (lexer->lookahead != '<') {
            return false;
        }
        advance(lexer);
    }

    if (mark) {
        lexer->mark_end(lexer);
    }

    int closing = 0;
    while (!is_line_end(lexer)) {
        if (lexer->lookahead == '=' && closing >= 2) {
            return true;
        }
        closing = lexer->lookahead == '>' ? closing + 1 : 0;
        advance(lexer);
    }

    return false;
}

// @, with a comment of LaTeX after it or alone
static bool scan_chunk_end(TSLexer *lexer, bool mark) {
    if (lexer->lookahead != '@') {
        return false;
    }
    advance(lexer);

    if (mark) {
        lexer->mark_end(lexer);
    }

    while (is_blank(lexer->lookahead) || lexer->lookahead == '\r') {
        advance(lexer);
    }

    return is_line_end(lexer) || lexer->lookahead == '%';
}

static void skip_blanks(TSLexer *lexer) {
    while (is_blank(lexer->lookahead)) {
        advance(lexer);
    }
}

// It begins in a line that is of the code
static bool scan_code(TSLexer *lexer) {
    bool inside = true;

    while (inside && !lexer->eof(lexer)) {
        to_line_end(lexer);
        if (!lexer->eof(lexer)) {
            advance(lexer);
        }
        lexer->mark_end(lexer);

        skip_blanks(lexer);
        bool ends = lexer->lookahead == '@' ? scan_chunk_end(lexer, false) : scan_chunk_start(lexer, false);
        inside = !ends;
    }

    return true;
}

// \Sexpr{, with the end of the token left before it
static bool at_inline(TSLexer *lexer) {
    const char *name = "Sexpr{";

    lexer->mark_end(lexer);
    advance(lexer);

    for (int index = 0; name[index] != '\0'; index++) {
        if (lexer->lookahead != name[index]) {
            return false;
        }
        advance(lexer);
    }

    return true;
}

static bool scan_latex(TSLexer *lexer, bool any) {
    bool line_start = false;

    while (!lexer->eof(lexer)) {
        if (line_start) {
            skip_blanks(lexer);
            if (scan_chunk_start(lexer, false)) {
                return true;
            }
            line_start = false;
        } else if (lexer->lookahead == '\\') {
            if (at_inline(lexer)) {
                return any;
            }
        } else {
            line_start = lexer->lookahead == '\n';
            advance(lexer);
        }

        lexer->mark_end(lexer);
        any = true;
    }

    return any;
}

void *tree_sitter_rnoweb_external_scanner_create(void) { return NULL; }

void tree_sitter_rnoweb_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_rnoweb_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_rnoweb_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}

bool tree_sitter_rnoweb_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid_symbols) {
    if (lexer->eof(lexer)) {
        return false;
    }

    bool any = false;

    if (lexer->get_column(lexer) == 0 && valid_symbols[CHUNK_START]) {
        any = is_blank(lexer->lookahead) || lexer->lookahead == '<';
        skip_blanks(lexer);

        if (valid_symbols[CHUNK_END] && lexer->lookahead == '@') {
            any = true;
            if (scan_chunk_end(lexer, true)) {
                lexer->result_symbol = CHUNK_END;
                return true;
            }
        } else if (scan_chunk_start(lexer, true)) {
            lexer->result_symbol = CHUNK_START;
            return true;
        }

        lexer->mark_end(lexer);
    }

    if (valid_symbols[CODE]) {
        lexer->result_symbol = CODE;
        return scan_code(lexer);
    }

    if (valid_symbols[LATEX]) {
        lexer->result_symbol = LATEX;
        return scan_latex(lexer, any);
    }

    return false;
}
