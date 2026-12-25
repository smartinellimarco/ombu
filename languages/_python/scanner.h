#include "tree_sitter/alloc.h"
#include "tree_sitter/array.h"
#include "tree_sitter/parser.h"

#include <string.h>
#include <wctype.h>

// The lines and the strings of Python, as its tokenizer reads them: a line ends its statement unless a bracket
// is open, and what a line is of is told by how far in it is.
// https://docs.python.org/3/reference/lexical_analysis.html#line-structure

enum {
    NEWLINE,
    INDENT,
    DEDENT,
    STRING_START,
    STRING_CONTENT,
    ESCAPE_INTERPOLATION,
    STRING_END,
    COMMENT,
    CLOSE_BRACKET,
    CLOSE_PAREN,
    CLOSE_BRACE,
    EXCEPT,
    OPEN_BRACKET,
    OPEN_PAREN,
    OPEN_BRACE,
    COLON,
    NO_BLOCK,
    STRAY_INDENT,
    LINE_START,
    ARGUMENTS,
    ARGUMENTS_OF_RULE,
    END_OF_ARGUMENTS,
    START_OF_WILDCARD,
};

enum { RAW = 1, FORMAT = 2, TRIPLE = 4, BYTES = 8, WILDCARDS = 16 };

// What one that has others defines before
#ifndef STRING_PREFIXES
#define STRING_PREFIXES "bfrtu"
#endif

#ifndef QUOTES
#define QUOTES "\"'`"
#endif

typedef struct {
    char quote;
    char flags;
    // The brackets that are open in what is written in its place, with the `{` of it
    uint8_t brackets;
} String;

typedef struct {
    Array(uint16_t) indents;
    Array(String) strings;
    uint8_t brackets;
    // Where the last line that ended in an error did: each ends once
    uint16_t error_column;
    // What a directive of Snakemake is given goes on over many lines, and in a rule its strings have wildcards
    bool inside_arguments;
    bool inside_arguments_of_rule;
} Scanner;

// Where the line that comes next starts, where the one before it ended, and the first comment on the way
typedef struct {
    bool found;
    uint16_t end;
    uint16_t indent;
    int32_t comment;
} Line;

#define MAX_WORD 9

static void advance(TSLexer *lexer) { lexer->advance(lexer, false); }

static void skip(TSLexer *lexer) { lexer->advance(lexer, true); }

static bool found(TSLexer *lexer, int symbol) {
    lexer->result_symbol = symbol;
    return true;
}

static bool is_name(int32_t c) { return c == '_' || iswalnum(c); }

static bool is_in(int32_t c, const char *signs) { return c > 0 && c < 128 && strchr(signs, (char)c); }

static bool is_one_of(const char *word, const char *const *words) {
    for (; *words; words++) {
        if (strcmp(word, *words) == 0) return true;
    }

    return false;
}

// The words that only a statement starts with
static bool starts_statement(const char *word) {
    static const char *const WORDS[] = {
        "assert", "break",  "class",    "continue", "def",  "del",    "except", "finally", "global",
        "import", "nonlocal", "pass",   "raise",    "return", "try",  "while",  "with",
        // Of Cython
        "cdef",   "cpdef",  "ctypedef", NULL};

    return is_one_of(word, WORDS);
}

static void read_word(TSLexer *lexer, char *word) {
    if (!iswalpha(lexer->lookahead)) return;

    size_t length = 0;
    for (; is_name(lexer->lookahead); advance(lexer)) {
        if (length < MAX_WORD) word[length++] = lexer->lookahead < 128 ? (char)lexer->lookahead : '?';
    }

    word[length] = '\0';
}

static uint16_t indent_of(Scanner *scanner) { return *array_back(&scanner->indents); }

static bool end_line(Scanner *scanner, TSLexer *lexer, int symbol) {
    array_clear(&scanner->strings);
    scanner->brackets = 0;
    scanner->error_column = 0;
    scanner->inside_arguments = false;
    scanner->inside_arguments_of_rule = false;

    return found(lexer, symbol);
}

// Strings

// From after a brace: the sign that follows the name in it, or 0 when the brace is only text, as in "\d{4}"
static int32_t after_name(TSLexer *lexer) {
    while (lexer->lookahead == ' ') advance(lexer);

    if (!is_name(lexer->lookahead) || iswdigit(lexer->lookahead)) return 0;

    while (is_name(lexer->lookahead)) advance(lexer);
    while (lexer->lookahead == ' ') advance(lexer);

    return is_in(lexer->lookahead, "},.[!:=") ? lexer->lookahead : 0;
}

// The quotes that end it, or one of the quotes in it
static bool scan_quotes(Scanner *scanner, TSLexer *lexer, String string) {
    advance(lexer);

    if (string.flags & TRIPLE) {
        for (int i = 0; i < 2; i++) {
            if (lexer->lookahead != string.quote) {
                lexer->mark_end(lexer);
                return found(lexer, STRING_CONTENT);
            }
            advance(lexer);
        }
    }

    lexer->mark_end(lexer);
    array_pop(&scanner->strings);

    return found(lexer, STRING_END);
}

// `{{`, `}}`, or the `{` before what is written in its place
static bool scan_brace(Scanner *scanner, TSLexer *lexer, String string) {
    int32_t brace = lexer->lookahead;
    int symbol = OPEN_BRACE;

    advance(lexer);
    lexer->mark_end(lexer);

    if (lexer->lookahead == brace) {
        advance(lexer);
        lexer->mark_end(lexer);
        return found(lexer, ESCAPE_INTERPOLATION);
    }

    if (brace == '}') return found(lexer, STRING_CONTENT);

    if (string.flags & WILDCARDS) {
        int32_t next = after_name(lexer);
        if (next == 0) return found(lexer, STRING_CONTENT);
        symbol = next == ',' ? START_OF_WILDCARD : OPEN_BRACE;
    }

    scanner->brackets++;
    array_back(&scanner->strings)->brackets = scanner->brackets;

    return found(lexer, symbol);
}

static void skip_escaped(TSLexer *lexer, String string) {
    advance(lexer);

    if (lexer->lookahead == '\r') advance(lexer);

    if (lexer->lookahead == string.quote || lexer->lookahead == '\\' || lexer->lookahead == '\n') advance(lexer);
}

static bool scan_string(Scanner *scanner, TSLexer *lexer) {
    String string = *array_back(&scanner->strings);
    bool has_content = false;

    while (!lexer->eof(lexer)) {
        int32_t c = lexer->lookahead;
        bool is_brace = (c == '{' || c == '}') && string.flags & FORMAT;

        if (c == string.quote || is_brace) {
            if (has_content) break;
            return is_brace ? scan_brace(scanner, lexer, string) : scan_quotes(scanner, lexer, string);
        }

        if (c == '\n' && !(string.flags & TRIPLE)) break;

        if (c == '\\' && string.flags & RAW) {
            skip_escaped(lexer, string);
        } else if (c == '\\') {
            lexer->mark_end(lexer);
            advance(lexer);

            // They are only text in the ones of bytes
            if (!(string.flags & BYTES) || !is_in(lexer->lookahead, "NuU")) return has_content && found(lexer, STRING_CONTENT);
        } else {
            advance(lexer);
        }

        lexer->mark_end(lexer);
        has_content = true;
    }

    if (has_content) return found(lexer, STRING_CONTENT);

    if (string.flags & TRIPLE) return false;

    // One that wasn't closed ends with its line
    lexer->mark_end(lexer);
    array_pop(&scanner->strings);

    return found(lexer, STRING_END);
}

static bool flags_of(const char *word, char *flags) {
    for (; *word; word++) {
        char c = *word | ' ';

        if (!is_in(c, STRING_PREFIXES)) return false;

        if (c == 'f' || c == 't') *flags |= FORMAT;
        if (c == 'r') *flags |= RAW;
        if (c == 'b') *flags |= BYTES;
    }

    return true;
}

static bool scan_string_start(Scanner *scanner, TSLexer *lexer, char flags) {
    String string = {(char)lexer->lookahead, flags, 0};

    if (scanner->inside_arguments_of_rule && !(flags & FORMAT)) string.flags |= FORMAT | WILDCARDS;

    advance(lexer);
    lexer->mark_end(lexer);

    if (lexer->lookahead == string.quote) {
        advance(lexer);
        if (lexer->lookahead == string.quote) {
            advance(lexer);
            lexer->mark_end(lexer);
            string.flags |= TRIPLE;
        }
    }

    array_push(&scanner->strings, string);

    return found(lexer, STRING_START);
}

// Lines

// Up to the first sign of a line, or false at the `\` that joins two, which the grammar reads
static bool skip_space(TSLexer *lexer, Line *line, bool skips_comments) {
    for (;;) {
        int32_t c = lexer->lookahead;

        if (c == '\n') {
            if (!line->found) line->end = lexer->get_column(lexer) + 1;
            line->found = true;
            line->indent = 0;
            skip(lexer);
        } else if (c == '\r' || c == '\f') {
            line->indent = 0;
            skip(lexer);
        } else if (c == ' ') {
            line->indent++;
            skip(lexer);
        } else if (c == '\t') {
            line->indent += 8;
            skip(lexer);
        } else if (c == '#' && line->found && skips_comments) {
            if (line->comment == -1) line->comment = line->indent;
            while (!lexer->eof(lexer) && lexer->lookahead != '\n') skip(lexer);
        } else if (c == '\\' && !line->found) {
            skip(lexer);
            if (!lexer->eof(lexer)) return false;
        } else {
            break;
        }
    }

    if (lexer->eof(lexer)) {
        if (!line->found) line->end = lexer->get_column(lexer) + 1;
        line->found = true;
        line->indent = 0;
    }

    return true;
}

// What the end of a line is, where the grammar can go on with it
static bool scan_line_end(Scanner *scanner, TSLexer *lexer, const bool *valid, Line line, bool is_lost) {
    uint16_t indent = indent_of(scanner);

    if (valid[END_OF_ARGUMENTS] && !is_lost && line.indent <= indent && line.comment <= (int32_t)indent) {
        return end_line(scanner, lexer, END_OF_ARGUMENTS);
    }

    if (valid[INDENT] && !is_lost && line.indent > indent) {
        array_push(&scanner->indents, line.indent);
        return end_line(scanner, lexer, INDENT);
    }

    if (valid[STRAY_INDENT] && !is_lost && line.indent > indent) {
        array_push(&scanner->indents, line.indent);
        return end_line(scanner, lexer, STRAY_INDENT);
    }

    if (valid[NO_BLOCK] && !is_lost) return end_line(scanner, lexer, NO_BLOCK);

    // The comments as far in as the block are of it
    if (valid[DEDENT] && line.indent < indent && line.comment < (int32_t)indent) {
        array_pop(&scanner->indents);
        return end_line(scanner, lexer, DEDENT);
    }

    // The line of a decorator that nothing follows
    if (valid[LINE_START] && !valid[DEDENT] && line.indent < indent) {
        return end_line(scanner, lexer, NEWLINE);
    }

    return valid[NEWLINE] && !is_lost && end_line(scanner, lexer, NEWLINE);
}

// A wildcard is over with its line
static bool scan_unclosed_wildcard(Scanner *scanner, TSLexer *lexer) {
    if (scanner->strings.size == 0) return false;

    String *string = array_back(&scanner->strings);
    if (!(string->flags & WILDCARDS) || string->flags & TRIPLE || scanner->brackets < string->brackets) return false;

    scanner->brackets = string->brackets - 1;
    string->brackets = 0;

    return found(lexer, CLOSE_BRACE);
}

// Whether a line starts something of its own, though what is above it isn't complete
static bool starts_anew(Scanner *scanner, TSLexer *lexer, Line line, const char *word, bool is_lost) {
    bool is_further_in = line.indent > indent_of(scanner);

    if (scanner->brackets == 0 && !scanner->inside_arguments) return true;

    // The next directive
    if (scanner->inside_arguments && !is_further_in && word[0] && lexer->lookahead == ':') return true;

    if (is_lost && !is_further_in && (word[0] || !is_in(lexer->lookahead, "])}"))) return true;

    // In Mojo `def(Int) -> Int` is a type
    return starts_statement(word) && (strcmp(word, "def") != 0 || lexer->lookahead == ' ');
}

static bool end_broken_line(Scanner *scanner, TSLexer *lexer, Line line, bool is_head) {
    int symbol = is_head ? COLON : NEWLINE;

    if (scanner->inside_arguments) {
        symbol = END_OF_ARGUMENTS;
    } else if (!is_head && line.indent > indent_of(scanner)) {
        symbol = STRAY_INDENT;
        array_push(&scanner->indents, line.indent);
    }

    end_line(scanner, lexer, symbol);
    scanner->error_column = is_head ? 0 : line.end;

    return true;
}

static bool scan_bracket(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    static const char SIGNS[] = "])}[({";
    static const int SYMBOLS[] = {CLOSE_BRACKET, CLOSE_PAREN, CLOSE_BRACE, OPEN_BRACKET, OPEN_PAREN, OPEN_BRACE};

    if (!is_in(lexer->lookahead, SIGNS)) return false;

    long at = strchr(SIGNS, (char)lexer->lookahead) - SIGNS;
    if (!valid[SYMBOLS[at]]) return false;

    if (at >= 3) {
        scanner->brackets++;
    } else if (scanner->brackets > 0) {
        scanner->brackets--;
    }

    advance(lexer);
    lexer->mark_end(lexer);

    return found(lexer, SYMBOLS[at]);
}

static bool scan_colon(Scanner *scanner, TSLexer *lexer) {
    advance(lexer);
    lexer->mark_end(lexer);

    // `{a:=^9}` has a format, and `(a := 9)` a name
    bool is_format = scanner->strings.size > 0 && array_back(&scanner->strings)->brackets == scanner->brackets;

    return (is_format || lexer->lookahead != '=') && found(lexer, COLON);
}

static bool python_scan(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    bool is_lost = valid[STRING_CONTENT] && valid[INDENT];

    if ((valid[ARGUMENTS] || valid[ARGUMENTS_OF_RULE]) && !is_lost) {
        scanner->inside_arguments = true;
        scanner->inside_arguments_of_rule = valid[ARGUMENTS_OF_RULE];
        return found(lexer, valid[ARGUMENTS] ? ARGUMENTS : ARGUMENTS_OF_RULE);
    }

    if (valid[STRING_CONTENT] && !is_lost && scanner->strings.size > 0) return scan_string(scanner, lexer);

    lexer->mark_end(lexer);

    Line line = {false, 0, 0, -1};
    bool is_known = valid[NEWLINE] || valid[INDENT] || valid[DEDENT] || valid[EXCEPT] || valid[END_OF_ARGUMENTS];
    if (!skip_space(lexer, &line, is_known)) return false;

    if (line.found && scan_unclosed_wildcard(scanner, lexer)) return true;

    if (line.found && scan_line_end(scanner, lexer, valid, line, is_lost)) return true;

    if (line.comment != -1) return false;

    bool can_end = line.found && (is_lost || (!is_known && !valid[LINE_START])) && line.end != scanner->error_column;

    char word[MAX_WORD + 1] = "";
    if (valid[STRING_START] || can_end) read_word(lexer, word);

    if (can_end && starts_anew(scanner, lexer, line, word, is_lost)) {
        return end_broken_line(scanner, lexer, line, valid[COLON] && !is_lost);
    }

    char flags = 0;
    if (valid[STRING_START] && is_in(lexer->lookahead, QUOTES) && flags_of(word, &flags)) {
        return scan_string_start(scanner, lexer, flags);
    }

    if (word[0]) return false;

    if (valid[COLON] && lexer->lookahead == ':') return scan_colon(scanner, lexer);

    return scan_bracket(scanner, lexer, valid);
}

static unsigned python_serialize(Scanner *scanner, char *buffer) {
    unsigned size = 0;
    unsigned strings = scanner->strings.size < 64 ? scanner->strings.size : 64;

    buffer[size++] = (char)(scanner->inside_arguments | scanner->inside_arguments_of_rule << 1);
    buffer[size++] = (char)scanner->brackets;
    buffer[size++] = (char)(scanner->error_column & 0xFF);
    buffer[size++] = (char)(scanner->error_column >> 8);
    buffer[size++] = (char)strings;

    memcpy(&buffer[size], scanner->strings.contents, strings * sizeof(String));
    size += strings * sizeof(String);

    for (uint32_t i = 1; i < scanner->indents.size && size + 2 <= TREE_SITTER_SERIALIZATION_BUFFER_SIZE; i++) {
        uint16_t indent = *array_get(&scanner->indents, i);
        buffer[size++] = (char)(indent & 0xFF);
        buffer[size++] = (char)(indent >> 8);
    }

    return size;
}

static void python_deserialize(Scanner *scanner, const char *buffer, unsigned length) {
    array_clear(&scanner->strings);
    array_clear(&scanner->indents);
    array_push(&scanner->indents, 0);
    scanner->brackets = 0;
    scanner->error_column = 0;
    scanner->inside_arguments = false;
    scanner->inside_arguments_of_rule = false;

    if (length == 0) return;

    unsigned size = 0;
    scanner->inside_arguments = buffer[size] & 1;
    scanner->inside_arguments_of_rule = buffer[size++] >> 1 & 1;
    scanner->brackets = (uint8_t)buffer[size++];
    scanner->error_column = (uint8_t)buffer[size] | (uint8_t)buffer[size + 1] << 8;
    size += 2;

    for (unsigned strings = (uint8_t)buffer[size++]; strings > 0; strings--) {
        String string = {buffer[size], buffer[size + 1], (uint8_t)buffer[size + 2]};
        array_push(&scanner->strings, string);
        size += sizeof(String);
    }

    for (; size + 1 < length; size += 2) {
        uint16_t indent = (uint8_t)buffer[size] | (uint8_t)buffer[size + 1] << 8;
        array_push(&scanner->indents, indent);
    }
}

static Scanner *python_create(void) {
    Scanner *scanner = ts_calloc(1, sizeof(Scanner));
    array_init(&scanner->indents);
    array_init(&scanner->strings);
    array_push(&scanner->indents, 0);

    return scanner;
}

static void python_destroy(Scanner *scanner) {
    array_delete(&scanner->indents);
    array_delete(&scanner->strings);
    ts_free(scanner);
}

#define PYTHON_SCANNER(name)                                                                                   \
    bool tree_sitter_##name##_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {        \
        return python_scan(payload, lexer, valid);                                                             \
    }                                                                                                          \
    unsigned tree_sitter_##name##_external_scanner_serialize(void *payload, char *buffer) {                    \
        return python_serialize(payload, buffer);                                                              \
    }                                                                                                          \
    void tree_sitter_##name##_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) { \
        python_deserialize(payload, buffer, length);                                                           \
    }                                                                                                          \
    void *tree_sitter_##name##_external_scanner_create(void) { return python_create(); }                       \
    void tree_sitter_##name##_external_scanner_destroy(void *payload) { python_destroy(payload); }
