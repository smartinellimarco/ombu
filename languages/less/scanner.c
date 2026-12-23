#include "tree_sitter/parser.h"

#include <string.h>
#include <wctype.h>

enum { DESCENDANT, COLON, PLUS, MINUS, END, ERROR_RECOVERY };

void *tree_sitter_less_external_scanner_create(void) { return NULL; }
void tree_sitter_less_external_scanner_destroy(void *payload) {}
unsigned tree_sitter_less_external_scanner_serialize(void *payload, char *buffer) { return 0; }
void tree_sitter_less_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}

static void next(TSLexer *lexer) { lexer->advance(lexer, false); }

static bool is_name(int32_t c) { return iswalnum(c) || c == '-' || c == '_' || c == '\\' || c > 127; }

static bool word(TSLexer *lexer, const char *word) {
    for (; *word; word++) {
        if (lexer->lookahead != *word) {
            return false;
        }

        next(lexer);
    }

    return true;
}

static void skip_string(TSLexer *lexer) {
    int32_t quote = lexer->lookahead;

    next(lexer);

    while (lexer->lookahead != quote && !lexer->eof(lexer)) {
        if (lexer->lookahead == '\\') {
            next(lexer);
        }

        next(lexer);
    }

    next(lexer);
}

// After its `/`
static void skip_comment(TSLexer *lexer) {
    if (lexer->lookahead == '/') {
        while (lexer->lookahead != '\n' && !lexer->eof(lexer)) {
            next(lexer);
        }
    } else if (lexer->lookahead == '*') {
        next(lexer);

        for (int32_t last = 0; !(last == '*' && lexer->lookahead == '/') && !lexer->eof(lexer); next(lexer)) {
            last = lexer->lookahead;
        }

        next(lexer);
    }
}

// What a `:` divides is a selector when a `{` comes before the `;` or the `}` that ends a declaration.
static bool opens_block(TSLexer *lexer) {
    while (!lexer->eof(lexer)) {
        switch (lexer->lookahead) {
            case '{':
                return true;
            case ';':
            case '}':
                return false;
            case '"':
            case '\'':
                skip_string(lexer);
                break;
            case '/':
                next(lexer);
                skip_comment(lexer);
                break;
            case '@':
            case '$':
                next(lexer);

                if (lexer->lookahead == '{') {
                    while (lexer->lookahead != '}' && !lexer->eof(lexer)) {
                        next(lexer);
                    }

                    next(lexer);
                }
                break;
            default:
                next(lexer);
        }
    }

    return false;
}

static bool descendant(TSLexer *lexer) {
    lexer->mark_end(lexer);
    lexer->result_symbol = DESCENDANT;

    switch (lexer->lookahead) {
        case '#':
        case '.':
        case '[':
        case '*':
        case '&':
        case '|':
            return true;
        case '@':
            next(lexer);
            return lexer->lookahead == '{';
        case ':':
            next(lexer);
            return !iswspace(lexer->lookahead) && opens_block(lexer);
        case 'w':
            // The guard of a rule: .a when (@b)
            return !word(lexer, "when") || is_name(lexer->lookahead);
        default:
            return is_name(lexer->lookahead);
    }
}

static bool colon(TSLexer *lexer) {
    next(lexer);

    if (lexer->lookahead == ':' || iswspace(lexer->lookahead)) {
        return false;
    }

    lexer->mark_end(lexer);
    lexer->result_symbol = COLON;

    return word(lexer, "extend(") || opens_block(lexer);
}

bool tree_sitter_less_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
    if (valid[ERROR_RECOVERY]) {
        return false;
    }

    // The end of a statement is before the blanks, and what else starts after them
    lexer->mark_end(lexer);

    bool blank = iswspace(lexer->lookahead);

    while (iswspace(lexer->lookahead)) {
        lexer->advance(lexer, true);
    }

    if (valid[END] && (lexer->lookahead == '}' || lexer->eof(lexer))) {
        lexer->result_symbol = END;
        return true;
    }

    if ((lexer->lookahead == '+' && valid[PLUS]) || (lexer->lookahead == '-' && valid[MINUS])) {
        lexer->result_symbol = lexer->lookahead == '+' ? PLUS : MINUS;
        next(lexer);
        lexer->mark_end(lexer);

        return !blank || iswspace(lexer->lookahead);
    }

    if (blank && valid[DESCENDANT]) {
        return descendant(lexer);
    }

    if (lexer->lookahead == ':' && valid[COLON]) {
        return colon(lexer);
    }

    return false;
}
