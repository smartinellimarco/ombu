#include "tree_sitter/alloc.h"
#include "tree_sitter/parser.h"

#include <string.h>

enum {
    BLOCK_COMMENT,
    LINE_COMMENT,
    QUOTED_TEXT,
    FIRST_WORD,
};

// As in the grammar, and in the same order
static const char *const WORDS[] = {
    "Ancestors", "CoInductive", "Datatype", "Definition",  "End",     "Finalise", "Inductive",  "Libs", "Overload",
    "Proof",     "QED",         "Quote",    "Resume",      "Termination", "Theorem",  "Theory", "Triviality", "Type",
};

enum { WORD_COUNT = sizeof WORDS / sizeof *WORDS };

enum { REGION_MARK = FIRST_WORD + WORD_COUNT };

static void advance(TSLexer *lexer) {
    lexer->advance(lexer, false);
}

static bool is_blank(int32_t c) {
    return c == ' ' || c == '\t' || c == '\n' || c == '\r' || c == '\f';
}

static bool is_name(int32_t c) {
    return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == '_' || c == '\'';
}

// The index of the word under the cursor, or -1
static int read_word(TSLexer *lexer) {
    char word[16];
    unsigned length = 0;

    while (is_name(lexer->lookahead) && length < sizeof word - 1) {
        word[length++] = (char)lexer->lookahead;
        advance(lexer);
    }

    word[length] = 0;

    for (int i = 0; i < WORD_COUNT; i++) {
        if (strcmp(word, WORDS[i]) == 0 && !is_name(lexer->lookahead)) {
            return i;
        }
    }

    return -1;
}

static void skip_line(TSLexer *lexer) {
    while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
        advance(lexer);
    }
}

// Up to the `*)` of a `(*`
static bool skip_comment(TSLexer *lexer) {
    unsigned depth = 1;

    while (depth > 0) {
        int32_t c = lexer->lookahead;

        if (lexer->eof(lexer)) {
            return false;
        }

        advance(lexer);

        if (c == '(' && lexer->lookahead == '*') {
            advance(lexer);

            if (lexer->lookahead == ')') {
                skip_line(lexer);
            } else {
                depth++;
            }
        } else if (c == '*' && lexer->lookahead == ')') {
            advance(lexer);
            depth--;
        }
    }

    return true;
}

// `(* a (* b *) *)`, and `(*) a` up to the end of its line
static bool read_comment(TSLexer *lexer) {
    if (lexer->lookahead == ')') {
        skip_line(lexer);
        lexer->result_symbol = LINE_COMMENT;
    } else if (skip_comment(lexer)) {
        lexer->result_symbol = BLOCK_COMMENT;
    } else {
        return false;
    }

    lexer->mark_end(lexer);
    return true;
}

static bool found_word(TSLexer *lexer, const bool *valid, int word) {
    if (word < 0 || !valid[FIRST_WORD + word]) {
        return false;
    }

    lexer->mark_end(lexer);
    lexer->result_symbol = FIRST_WORD + word;
    return true;
}

// What HOL reads: up to the line of the word that closes it, without the blanks before
static bool read_quoted_text(TSLexer *lexer, const bool *valid) {
    bool some = false;

    while (!lexer->eof(lexer)) {
        int32_t c = lexer->lookahead;

        lexer->advance(lexer, is_blank(c) && !some);

        if (c == '\n' && is_name(lexer->lookahead)) {
            int word = read_word(lexer);

            if (word >= 0) {
                return some || found_word(lexer, valid, word);
            }

            lexer->mark_end(lexer);
            some = true;
        } else if (!is_blank(c)) {
            lexer->mark_end(lexer);
            some = true;
        }
    }

    return some;
}

static bool starts_region(int32_t c) {
    return c == '[' || (is_name(c) && !(c >= '0' && c <= '9'));
}

static void skip_string(TSLexer *lexer) {
    while (!lexer->eof(lexer) && lexer->lookahead != '"') {
        if (lexer->lookahead == '\\') {
            advance(lexer);
        }

        advance(lexer);
    }

    advance(lexer);
}

// "`" goes before the regions of MLKit, and around the terms of HOL. The one that closes a term has no name after it,
// but for some: the first one of a file looks at all of them, and says it for the others.
static bool has_terms(TSLexer *lexer) {
    while (!lexer->eof(lexer)) {
        int32_t c = lexer->lookahead;

        advance(lexer);

        if (c == '"') {
            skip_string(lexer);
        } else if (c == '(' && lexer->lookahead == '*') {
            advance(lexer);
            skip_comment(lexer);
        } else if (c == '`' && !starts_region(lexer->lookahead)) {
            return true;
        }
    }

    return false;
}

static bool read_region_mark(TSLexer *lexer, bool *has_regions) {
    advance(lexer);
    lexer->mark_end(lexer);
    lexer->result_symbol = REGION_MARK;

    if (!starts_region(lexer->lookahead)) {
        return false;
    }

    *has_regions = *has_regions || !has_terms(lexer);

    return *has_regions;
}

void *tree_sitter_sml_external_scanner_create(void) {
    return ts_calloc(1, sizeof(bool));
}

void tree_sitter_sml_external_scanner_destroy(void *payload) {
    ts_free(payload);
}

unsigned tree_sitter_sml_external_scanner_serialize(void *payload, char *buffer) {
    buffer[0] = *(bool *)payload;
    return 1;
}

void tree_sitter_sml_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
    *(bool *)payload = length > 0 && buffer[0];
}

bool tree_sitter_sml_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
    bool recovering = valid[QUOTED_TEXT] && valid[FIRST_WORD];

    if (valid[QUOTED_TEXT] && !recovering) {
        lexer->result_symbol = QUOTED_TEXT;
        return read_quoted_text(lexer, valid);
    }

    while (is_blank(lexer->lookahead)) {
        lexer->advance(lexer, true);
    }

    if (lexer->lookahead == '(') {
        advance(lexer);

        if (lexer->lookahead != '*') {
            return false;
        }

        advance(lexer);
        return read_comment(lexer);
    }

    if (lexer->lookahead == '`') {
        return valid[REGION_MARK] && read_region_mark(lexer, payload);
    }

    if (lexer->get_column(lexer) > 0) {
        return false;
    }

    return found_word(lexer, valid, read_word(lexer));
}
