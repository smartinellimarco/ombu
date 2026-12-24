#include "tree_sitter/alloc.h"
#include "tree_sitter/parser.h"

#include <string.h>
#include <wctype.h>

enum {
    MARGIN,
    AT,
    FENCE,
    TEXT,
    FENCED_LINE,
    EXAMPLE_LINE,
    IS_CODE,
    IS_PROSE,
    IS_TITLED,
    PATH,
    REFERENCE,

    // Never given: they say what the grammar has a place for, a name in any line or only in this one
    TYPE_AHEAD,
    NAME_AHEAD,
    NAME_HERE,
    COMMA_AHEAD,
    RECOVERING,
};

typedef enum {
    LINE_START,
    AFTER_MARGIN,
    INSIDE,
} Place;

typedef struct {
    uint8_t place;
    uint8_t fence;
} Scanner;

static void advance(TSLexer *lexer) { lexer->advance(lexer, false); }

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r'; }

static bool is_letter(int32_t c) { return iswalpha(c) || c == '_'; }

static uint8_t count_backticks(TSLexer *lexer) {
    uint8_t count = 0;

    while (lexer->lookahead == '`' && count < UINT8_MAX) {
        advance(lexer);
        count++;
    }

    return count;
}

typedef struct {
    bool has_fence;
    bool has_more_lines;
} Example;

// What the lines of an example have, up to the next tag. Only the first line of each one asks for it.
static Example look_at_example(TSLexer *lexer) {
    Example example = {false, false};
    bool is_first = true;
    bool is_start = true;

    while (!lexer->eof(lexer)) {
        int32_t c = lexer->lookahead;

        if (c == '\n') {
            advance(lexer);
            is_first = false;
            is_start = true;

            while (is_blank(lexer->lookahead)) {
                advance(lexer);
            }

            if (lexer->lookahead == '*') {
                advance(lexer);

                if (lexer->lookahead == '/') {
                    return example;
                }
            }

            continue;
        }

        if (is_blank(c)) {
            advance(lexer);
            continue;
        }

        if (is_start && c == '`' && count_backticks(lexer) >= 3) {
            example.has_fence = true;
            return example;
        }

        if (is_start && !is_first && c == '@') {
            advance(lexer);

            if (is_letter(lexer->lookahead)) {
                return example;
            }
        }

        if (c == '*') {
            advance(lexer);

            if (lexer->lookahead == '/') {
                return example;
            }
        }

        example.has_more_lines = example.has_more_lines || !is_first;
        is_start = false;

        if (lexer->lookahead == c) {
            advance(lexer);
        }
    }

    return example;
}

// It has no width: what an example is, before it
static bool scan_example(Scanner *scanner, TSLexer *lexer) {
    Example example = look_at_example(lexer);

    if (example.has_fence) {
        lexer->result_symbol = IS_PROSE;
    } else if (scanner->place == INSIDE && example.has_more_lines) {
        lexer->result_symbol = IS_TITLED;
    } else {
        lexer->result_symbol = IS_CODE;
        scanner->place = AFTER_MARGIN;
    }

    return true;
}

// Up to the end of the line, with it, or to the end of the comment
static bool scan_line(Scanner *scanner, TSLexer *lexer, int symbol) {
    bool has_code = false;

    while (!lexer->eof(lexer)) {
        int32_t c = lexer->lookahead;
        advance(lexer);

        if (c == '*' && lexer->lookahead == '/') {
            break;
        }

        if (!is_blank(c)) {
            lexer->mark_end(lexer);
            has_code = true;
        }

        if (c == '\n') {
            scanner->place = LINE_START;
            break;
        }
    }

    lexer->result_symbol = symbol;

    return has_code;
}

// As a line, and up to a `{@`. Something of it may be read already.
static bool scan_text(Scanner *scanner, TSLexer *lexer, bool has_text, bool in_code) {
    scanner->place = INSIDE;
    lexer->result_symbol = TEXT;

    while (!lexer->eof(lexer)) {
        int32_t c = lexer->lookahead;
        advance(lexer);

        if (c == '*' && lexer->lookahead == '/') {
            break;
        }

        if (c == '{' && lexer->lookahead == '@' && !in_code) {
            advance(lexer);

            if (is_letter(lexer->lookahead)) {
                break;
            }
        }

        if (c == '\\' && lexer->lookahead != '\n' && lexer->lookahead != '*') {
            advance(lexer);
        }

        in_code = in_code != (c == '`');

        if (!is_blank(c)) {
            lexer->mark_end(lexer);
            has_text = true;
        }

        if (c == '\n') {
            scanner->place = LINE_START;
            break;
        }
    }

    return has_text;
}

// A run with no blanks, without the signs that end a sentence. `is_reference` is told when it is no word:
// `A#b`, and not `the`.
static bool scan_path(TSLexer *lexer, bool *is_reference) {
    bool has_path = false;
    int depth = 0;

    while (!lexer->eof(lexer) && !iswspace(lexer->lookahead)) {
        int32_t c = lexer->lookahead;

        if (c == '{' || c == '}' || c == '`' || (c == ')' && depth == 0)) {
            break;
        }

        advance(lexer);

        if (c == '*' && lexer->lookahead == '/') {
            break;
        }

        depth += c == '(' ? 1 : c == ')' ? -1 : 0;

        if (strchr(".,:;", (char)c) == NULL || c > 127) {
            lexer->mark_end(lexer);
            *is_reference = *is_reference || (has_path && c < 128 && strchr("#~/(", (char)c) != NULL);
            has_path = has_path || c != '-' || !iswspace(lexer->lookahead);
        } else if (c == '.' && is_letter(lexer->lookahead)) {
            *is_reference = true;
        }
    }

    return has_path;
}

typedef enum {
    NO_MARGIN,
    HAS_MARGIN,
    COMMENT_END,
} Margin;

// The star of a line and one blank after it, unless it ends the comment. A line with none has its blanks.
static Margin scan_margin(TSLexer *lexer) {
    bool has_blanks = is_blank(lexer->lookahead);

    while (is_blank(lexer->lookahead)) {
        advance(lexer);
    }

    lexer->mark_end(lexer);

    if (lexer->lookahead != '*') {
        return has_blanks ? HAS_MARGIN : NO_MARGIN;
    }

    advance(lexer);

    if (is_blank(lexer->lookahead)) {
        advance(lexer);
        lexer->mark_end(lexer);
        return HAS_MARGIN;
    }

    lexer->mark_end(lexer);

    while (lexer->lookahead == '*') {
        advance(lexer);
    }

    return lexer->lookahead == '/' ? COMMENT_END : HAS_MARGIN;
}

// It opens a block, or closes the one that is open. When all of it is in a line, it is text.
static bool scan_fence(Scanner *scanner, TSLexer *lexer) {
    uint8_t count = count_backticks(lexer);
    bool is_open = scanner->fence > 0;

    if (count < 3 || count < scanner->fence) {
        return false;
    }

    lexer->mark_end(lexer);

    while (!is_open && lexer->lookahead != '\n' && !lexer->eof(lexer)) {
        if (lexer->lookahead == '`') {
            return false;
        }

        advance(lexer);
    }

    scanner->fence = is_open ? 0 : count;
    scanner->place = INSIDE;
    lexer->result_symbol = FENCE;

    return true;
}

static bool scan_code(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    while (is_blank(lexer->lookahead)) {
        advance(lexer);
    }

    if (valid[FENCED_LINE]) {
        return (lexer->lookahead == '`' && scan_fence(scanner, lexer)) || scan_line(scanner, lexer, FENCED_LINE);
    }

    if (lexer->lookahead == '@') {
        advance(lexer);
        lexer->mark_end(lexer);

        if (is_letter(lexer->lookahead)) {
            scanner->place = INSIDE;
            lexer->result_symbol = AT;
            return true;
        }
    }

    return scan_line(scanner, lexer, EXAMPLE_LINE);
}

// `@param` where a line starts, and in the middle of one when nothing but a blank follows its name:
// `@private @const {A}`, and not `@see @a/b`.
static bool scan_at(const Scanner *scanner, TSLexer *lexer) {
    advance(lexer);
    lexer->mark_end(lexer);

    if (!is_letter(lexer->lookahead) || scanner->place != INSIDE) {
        return is_letter(lexer->lookahead);
    }

    while (iswalnum(lexer->lookahead) || lexer->lookahead == '-' || lexer->lookahead == '_') {
        advance(lexer);
    }

    return iswspace(lexer->lookahead) || lexer->lookahead == '{' || lexer->lookahead == '*';
}

static bool is_name(int32_t c) { return is_letter(c) || c == '$' || c == '[' || c == '.' || c > 127; }

static bool scan(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    bool is_recovering = valid[RECOVERING];
    lexer->mark_end(lexer);

    if (scanner->place == LINE_START) {
        scanner->place = AFTER_MARGIN;
        lexer->result_symbol = MARGIN;

        Margin margin = scan_margin(lexer);

        if (margin != NO_MARGIN) {
            return margin == HAS_MARGIN;
        }
    }

    if (scanner->place == AFTER_MARGIN && !is_recovering && (valid[FENCED_LINE] || valid[EXAMPLE_LINE])) {
        return scan_code(scanner, lexer, valid);
    }

    while (is_blank(lexer->lookahead)) {
        lexer->advance(lexer, true);
    }

    lexer->mark_end(lexer);
    int32_t c = lexer->lookahead;

    if (c == '\n') {
        advance(lexer);
        lexer->mark_end(lexer);
        scanner->place = LINE_START;
        lexer->result_symbol = MARGIN;
        return true;
    }

    // What a fence says of its code
    if (scanner->fence > 0) {
        return false;
    }

    bool has_text = false;
    bool in_code = false;
    bool is_reference = false;

    if (c == '@' && valid[AT]) {
        if (scan_at(scanner, lexer)) {
            scanner->place = INSIDE;
            lexer->result_symbol = AT;
            return true;
        }

        has_text = true;
        is_reference = true;
    }

    if (is_recovering) {
        return false;
    }

    if (valid[IS_CODE] && !has_text) {
        return scan_example(scanner, lexer);
    }

    bool has_name = valid[NAME_AHEAD] || (valid[NAME_HERE] && scanner->place == INSIDE);

    if ((valid[TYPE_AHEAD] && c == '{') || (valid[COMMA_AHEAD] && c == ',') || (has_name && is_name(c))) {
        return false;
    }

    if (c == '`' && valid[FENCE]) {
        if (scan_fence(scanner, lexer)) {
            return true;
        }

        has_text = true;
        in_code = true;
    }

    if ((valid[PATH] || valid[REFERENCE]) && scanner->place == INSIDE && c != '*' && !in_code) {
        has_text = scan_path(lexer, &is_reference) || has_text;

        if (has_text && (valid[PATH] || is_reference)) {
            lexer->result_symbol = valid[PATH] ? PATH : REFERENCE;
            return true;
        }
    }

    return valid[TEXT] && scan_text(scanner, lexer, has_text, in_code);
}

void *tree_sitter_jsdoc_external_scanner_create(void) { return ts_calloc(1, sizeof(Scanner)); }

void tree_sitter_jsdoc_external_scanner_destroy(void *payload) { ts_free(payload); }

unsigned tree_sitter_jsdoc_external_scanner_serialize(void *payload, char *buffer) {
    memcpy(buffer, payload, sizeof(Scanner));

    return sizeof(Scanner);
}

void tree_sitter_jsdoc_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
    Scanner *scanner = payload;
    scanner->place = INSIDE;
    scanner->fence = 0;

    if (length == sizeof(Scanner)) {
        memcpy(scanner, buffer, length);
    }
}

bool tree_sitter_jsdoc_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
    return scan(payload, lexer, valid);
}
