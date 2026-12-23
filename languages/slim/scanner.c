#include "tree_sitter/array.h"
#include "tree_sitter/parser.h"

#include <string.h>
#include <wctype.h>

// Where the lines end, and what depends on what comes after it in the line. A deeper line is inside of the
// one above it, or goes on with its text.

enum TokenType {
    NEWLINE,
    INDENT,
    DEDENT,
    TEXT_BREAK,
    ATTRIBUTE_NAME,
    BOOLEAN_NAME,
    TAG_TEXT,
    TEXT,
    HTML_START,
    QUOTED_TEXT,
    SINGLE_QUOTED_TEXT,
    RUBY_LINE,
    RUBY,
    RUBY_VALUE,
    INTERPOLATED,
    COMMENT,
    ENGINE_TEXT,
    RAW_ENGINE_TEXT,
    ERROR_SENTINEL,
};

typedef Array(uint16_t) Indents;

#define MAX_WORD 8

static void advance(TSLexer *lexer) { lexer->advance(lexer, false); }

static void skip(TSLexer *lexer) { lexer->advance(lexer, true); }

static bool is_line_end(TSLexer *lexer) {
    return lexer->eof(lexer) || lexer->lookahead == '\n' || lexer->lookahead == '\r';
}

static bool is_blank(int32_t c) { return c == ' ' || c == '\t'; }

static bool is_one_of(int32_t c, const char *signs) {
    for (; *signs; signs++) {
        if (c == *signs) return true;
    }

    return false;
}

static bool is_word(int32_t c) { return iswalnum(c) || c == '_'; }

static bool found(TSLexer *lexer, enum TokenType token) {
    lexer->result_symbol = token;
    return true;
}

static uint16_t top(const Indents *indents) { return indents->size == 0 ? 0 : *array_back(indents); }

static bool scan_line_break(Indents *indents, TSLexer *lexer, const bool *valid_symbols) {
    uint32_t column = lexer->eof(lexer) ? 0 : lexer->get_column(lexer);
    bool is_deeper = !lexer->eof(lexer) && column > top(indents);

    if (valid_symbols[TEXT_BREAK] && is_deeper) {
        lexer->mark_end(lexer);
        return found(lexer, TEXT_BREAK);
    }

    if (valid_symbols[INDENT] && is_deeper) {
        array_push(indents, column);
        return found(lexer, INDENT);
    }

    if (valid_symbols[NEWLINE]) return found(lexer, NEWLINE);

    if (valid_symbols[DEDENT] && column < top(indents)) {
        array_pop(indents);
        if (column > top(indents)) array_push(indents, column);
        return found(lexer, DEDENT);
    }

    return false;
}

// The lines below that are deeper, in one token. With interpolation it is cut at a `#{`.
static bool scan_block(const Indents *indents, TSLexer *lexer, enum TokenType token) {
    bool has_text = false;

    while (!lexer->eof(lexer)) {
        while (!is_line_end(lexer)) {
            if (token == ENGINE_TEXT && lexer->lookahead == '#') {
                advance(lexer);
                if (lexer->lookahead == '{') return has_text && found(lexer, token);
            } else {
                advance(lexer);
            }

            has_text = true;
            lexer->mark_end(lexer);
        }

        while (iswspace(lexer->lookahead)) lexer->advance(lexer, !has_text);

        if (lexer->eof(lexer) || lexer->get_column(lexer) <= top(indents)) break;
    }

    return has_text && found(lexer, token);
}

// A name before a `=`, or with no value between brackets. Without one, `has_name` says if it read something.
static bool scan_attribute_name(TSLexer *lexer, const bool *valid_symbols, bool *has_name) {

    while (!is_line_end(lexer) && !is_blank(lexer->lookahead) && !is_one_of(lexer->lookahead, "\"'<>/=()[]{}*#")) {
        advance(lexer);
        *has_name = true;
    }

    if (!*has_name) return false;

    lexer->mark_end(lexer);
    while (is_blank(lexer->lookahead)) advance(lexer);

    if (lexer->lookahead == '=' && valid_symbols[ATTRIBUTE_NAME]) return found(lexer, ATTRIBUTE_NAME);

    return valid_symbols[BOOLEAN_NAME] && found(lexer, BOOLEAN_NAME);
}

// Up to a `#{`, that isn't `\#{`, or to the end of the line or the quote.
static bool scan_text(TSLexer *lexer, enum TokenType token, bool has_text) {
    int32_t quote = token == QUOTED_TEXT ? '"' : token == SINGLE_QUOTED_TEXT ? '\'' : 0;

    while (!lexer->eof(lexer) && (quote || !is_line_end(lexer)) && !(quote && lexer->lookahead == quote)) {
        if (lexer->lookahead == '#') {
            if (!has_text) lexer->mark_end(lexer);
            advance(lexer);
            if (lexer->lookahead == '{') break;
        } else if (lexer->lookahead == '\\') {
            advance(lexer);
            if (!is_line_end(lexer)) advance(lexer);
        } else {
            advance(lexer);
        }

        has_text = true;
        lexer->mark_end(lexer);
    }

    return has_text && found(lexer, token);
}

static void read_word(TSLexer *lexer, char *word) {
    size_t length = 0;

    while (is_word(lexer->lookahead)) {
        if (length < MAX_WORD - 1) word[length++] = (char)lexer->lookahead;
        advance(lexer);
    }

    word[length] = 0;
}

// At the start of a line of Ruby. The ones that open a block are words of the grammar.
static bool is_control(const char *word) {
    static const char *const WORDS[] = {"begin", "case", "else", "elsif", "ensure", "for", "if", "rescue", "unless",
                                        "until", "when", "while"};

    for (size_t i = 0; i < sizeof WORDS / sizeof *WORDS; i++) {
        if (strcmp(word, WORDS[i]) == 0) return true;
    }

    return false;
}

// After a `do`: only its parameters up to the end of the line.
static bool ends_in_block(TSLexer *lexer) {
    while (is_blank(lexer->lookahead)) advance(lexer);

    if (lexer->lookahead == '|') {
        advance(lexer);
        while (!is_line_end(lexer) && lexer->lookahead != '|') advance(lexer);
        if (lexer->lookahead == '|') advance(lexer);
        while (is_blank(lexer->lookahead)) advance(lexer);
    }

    return is_line_end(lexer);
}

// To the end of the line, or to the ` do |a|` that ends it. After a `,` or a `\` it goes on in the next.
static bool scan_ruby(TSLexer *lexer, enum TokenType token) {
    char word[MAX_WORD];
    int32_t last = 0;

    read_word(lexer, word);
    if (token == RUBY_LINE && is_control(word) && !is_word(lexer->lookahead) && lexer->lookahead != ':') return false;
    if (strcmp(word, "do") == 0 && ends_in_block(lexer)) return false;

    bool has_code = word[0] != 0;
    if (has_code) lexer->mark_end(lexer);

    while (!lexer->eof(lexer)) {
        if (is_line_end(lexer)) {
            if (last != ',' && last != '\\') break;
            advance(lexer);
            continue;
        }

        if (!is_blank(lexer->lookahead)) {
            last = lexer->lookahead;
            advance(lexer);
            has_code = true;
            lexer->mark_end(lexer);
            continue;
        }

        advance(lexer);
        if (lexer->lookahead != 'd') continue;

        read_word(lexer, word);
        if (strcmp(word, "do") == 0 && ends_in_block(lexer)) break;

        last = 'd';
        has_code = true;
        lexer->mark_end(lexer);
    }

    return has_code && found(lexer, token);
}

// Up to the bracket around it, or in an attribute up to a space, with what is in its own brackets whole.
static bool scan_ruby_value(TSLexer *lexer, enum TokenType token) {
    bool has_code = false;
    int depth = 0;

    while (!lexer->eof(lexer)) {
        int32_t c = lexer->lookahead;

        if (depth == 0 && iswspace(c) && token == RUBY_VALUE) break;
        if (token == INTERPOLATED && is_line_end(lexer)) break;
        if (c == '(' || c == '[' || c == '{') depth++;
        if ((c == ')' || c == ']' || c == '}') && depth-- == 0) break;

        advance(lexer);
        has_code = true;

        if (c == '"' || c == '\'') {
            while (!is_line_end(lexer) && lexer->lookahead != c) {
                if (lexer->lookahead == '\\') advance(lexer);
                advance(lexer);
            }
            advance(lexer);
        }
    }

    lexer->mark_end(lexer);

    return has_code && found(lexer, token);
}

bool tree_sitter_slim_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid_symbols) {
    Indents *indents = payload;

    if (valid_symbols[ERROR_SENTINEL]) return false;

    lexer->mark_end(lexer);

    if (valid_symbols[QUOTED_TEXT]) return scan_text(lexer, QUOTED_TEXT, false);
    if (valid_symbols[SINGLE_QUOTED_TEXT]) return scan_text(lexer, SINGLE_QUOTED_TEXT, false);
    if (valid_symbols[INTERPOLATED]) return scan_ruby_value(lexer, INTERPOLATED);

    if (valid_symbols[COMMENT] || valid_symbols[ENGINE_TEXT] || valid_symbols[RAW_ENGINE_TEXT]) {
        enum TokenType token = valid_symbols[COMMENT] ? COMMENT : valid_symbols[ENGINE_TEXT] ? ENGINE_TEXT : RAW_ENGINE_TEXT;

        if (scan_block(indents, lexer, token)) return true;
        return lexer->lookahead != '{' && scan_line_break(indents, lexer, valid_symbols);
    }

    if (valid_symbols[BOOLEAN_NAME]) {
        bool has_name = false;
        while (iswspace(lexer->lookahead)) skip(lexer);
        return scan_attribute_name(lexer, valid_symbols, &has_name);
    }

    bool has_space = is_blank(lexer->lookahead);
    while (is_blank(lexer->lookahead)) skip(lexer);

    if (is_line_end(lexer)) {
        while (iswspace(lexer->lookahead)) skip(lexer);
        if (scan_line_break(indents, lexer, valid_symbols)) return true;
    }

    if (valid_symbols[HTML_START] && lexer->lookahead == '<') return scan_text(lexer, HTML_START, false);
    if (valid_symbols[RUBY_LINE]) return scan_ruby(lexer, RUBY_LINE);
    if (valid_symbols[RUBY]) return scan_ruby(lexer, RUBY);

    if (valid_symbols[RUBY_VALUE] && lexer->lookahead != '"' && lexer->lookahead != '\'') {
        return scan_ruby_value(lexer, RUBY_VALUE);
    }

    if (valid_symbols[TAG_TEXT]) {
        bool has_text = false;

        if (!has_space || is_one_of(lexer->lookahead, "=/*([{")) return false;
        if (valid_symbols[ATTRIBUTE_NAME] && scan_attribute_name(lexer, valid_symbols, &has_text)) return true;
        return scan_text(lexer, TAG_TEXT, has_text);
    }

    return valid_symbols[TEXT] && scan_text(lexer, TEXT, false);
}

void *tree_sitter_slim_external_scanner_create(void) {
    Indents *indents = ts_calloc(1, sizeof(Indents));
    array_init(indents);
    return indents;
}

void tree_sitter_slim_external_scanner_destroy(void *payload) {
    array_delete((Indents *)payload);
    ts_free(payload);
}

unsigned tree_sitter_slim_external_scanner_serialize(void *payload, char *buffer) {
    Indents *indents = payload;
    unsigned size = indents->size * sizeof(uint16_t);

    if (size > TREE_SITTER_SERIALIZATION_BUFFER_SIZE) return 0;
    if (size > 0) memcpy(buffer, indents->contents, size);

    return size;
}

void tree_sitter_slim_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
    Indents *indents = payload;

    array_clear(indents);
    if (length == 0) return;

    array_grow_by(indents, length / sizeof(uint16_t));
    memcpy(indents->contents, buffer, length);
}
