#include "tree_sitter/alloc.h"
#include "tree_sitter/parser.h"

#include <string.h>
#include <wctype.h>

// The text of a field, up to its `<<<` or to a link

enum { MARKUP, HTML, MARKDOWN, PLAIN, RST, INDENT, ITEM_INDENT, DEDENT, RECOVERY };

static const char *names[] = {[HTML] = "HTML", [MARKDOWN] = "Markdown", [PLAIN] = "Text", [RST] = "RST"};

#define MAX_DEPTH 32

typedef struct {
    char markup;
    unsigned char depth;
    unsigned char columns[MAX_DEPTH];
} Scanner;

static void advance(TSLexer *lexer) { lexer->advance(lexer, false); }

static bool take(TSLexer *lexer, const char *word) {
    for (; *word; word++) {
        if (lexer->lookahead != *word) return false;
        advance(lexer);
    }

    return true;
}

static unsigned open_column(const Scanner *scanner) {
    return scanner->depth > 0 ? scanner->columns[scanner->depth - 1] : 0;
}

static bool scan_markup(Scanner *scanner, TSLexer *lexer) {
    char word[16];
    unsigned length = 0;

    while (lexer->lookahead == ' ' || lexer->lookahead == '\t') lexer->advance(lexer, true);

    for (; iswalpha(lexer->lookahead) && length < sizeof(word) - 1; length++) {
        word[length] = (char)lexer->lookahead;
        advance(lexer);
    }

    word[length] = 0;
    lexer->result_symbol = MARKUP;

    for (char markup = HTML; markup <= RST; markup++) {
        if (strcmp(word, names[(int)markup]) == 0) scanner->markup = markup;
    }

    return length > 0;
}

// Up to a `LINK: ` or an `ANCHOR: ` after its `[`, or to a `<<<` under its field
static bool scan_text(Scanner *scanner, TSLexer *lexer) {
    unsigned open = open_column(scanner);
    bool is_blank = lexer->get_column(lexer) <= open;
    bool has_text = false;
    lexer->result_symbol = scanner->markup;

    while (!lexer->eof(lexer)) {
        lexer->mark_end(lexer);

        if (is_blank && lexer->get_column(lexer) == open && take(lexer, "<<<")) return has_text;

        if (lexer->lookahead == '[') {
            advance(lexer);
            if (take(lexer, lexer->lookahead == 'L' ? "LINK: " : "ANCHOR: ")) return has_text;
            has_text = true;
            is_blank = false;
            continue;
        }

        bool is_space = iswspace(lexer->lookahead);
        is_blank = lexer->lookahead == '\n' || (is_blank && is_space);
        has_text = has_text || !is_space;
        advance(lexer);
    }

    lexer->mark_end(lexer);

    return has_text;
}

// Whether the next field is of what is open, or opens or closes something
static bool scan_column(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    bool has_newline = false;
    unsigned open = open_column(scanner);
    lexer->mark_end(lexer);

    while (iswspace(lexer->lookahead)) {
        has_newline = has_newline || lexer->lookahead == '\n';
        lexer->advance(lexer, true);
    }

    has_newline = has_newline || lexer->eof(lexer);
    unsigned column = lexer->eof(lexer) ? 0 : lexer->get_column(lexer);

    if (valid[has_newline ? INDENT : ITEM_INDENT] && column > open && column < 256 && scanner->depth < MAX_DEPTH) {
        scanner->columns[scanner->depth++] = (unsigned char)column;
        lexer->result_symbol = has_newline ? INDENT : ITEM_INDENT;
        return true;
    }

    if (valid[DEDENT] && scanner->depth > 0 && has_newline && (column < open || lexer->lookahead == '[')) {
        scanner->depth--;
        lexer->result_symbol = DEDENT;
        return true;
    }

    return false;
}

void *tree_sitter_strictdoc_external_scanner_create(void) {
    Scanner *scanner = ts_calloc(1, sizeof(Scanner));
    scanner->markup = RST;

    return scanner;
}

void tree_sitter_strictdoc_external_scanner_destroy(void *payload) { ts_free(payload); }

unsigned tree_sitter_strictdoc_external_scanner_serialize(void *payload, char *buffer) {
    Scanner *scanner = payload;
    buffer[0] = scanner->markup;
    memcpy(buffer + 1, scanner->columns, scanner->depth);

    return scanner->depth + 1;
}

void tree_sitter_strictdoc_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
    Scanner *scanner = payload;
    scanner->markup = length > 0 ? buffer[0] : RST;
    scanner->depth = length > 0 ? length - 1 : 0;
    memcpy(scanner->columns, buffer + 1, scanner->depth);
}

bool tree_sitter_strictdoc_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
    if (valid[RECOVERY]) return false;
    if (valid[MARKUP]) return scan_markup(payload, lexer);
    if (valid[RST]) return scan_text(payload, lexer);

    return scan_column(payload, lexer, valid);
}
