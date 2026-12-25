#include "tree_sitter/alloc.h"
#include "tree_sitter/parser.h"

#include <stddef.h>
#include <string.h>
#include <wctype.h>

// What is open in a wiki, and where each thing ends. What a macro has is of the macro whatever is in it,
// so its end closes all that is still open.

enum {
    NEWLINE,
    SOFT_BREAK,
    PLAIN,
    LITERAL,
    HEADING1,
    HEADING2,
    HEADING3,
    HEADING4,
    HEADING5,
    HEADING6,
    HEADING_END,
    LIST_ITEM,
    RULE,
    QUOTE,
    CELL,
    HEADER,
    BOLD,
    ITALIC,
    UNDERLINE,
    STRIKETHROUGH,
    MONOSPACE,
    SUPERSCRIPT,
    SUBSCRIPT,
    FORMAT_END,
    FORMAT_CUT,
    GROUP,
    GROUP_END,
    PARAMETERS,
    ROW_PARAMETERS,
    LINK,
    LABELED_LINK,
    LABEL_END,
    LINK_END,
    REFERENCE,
    VERBATIM,
    MACRO,
    RAW_MACRO,
    CUT_MACRO,
    VOID_MACRO,
    LONE_MACRO,
    MACRO_END,
    RAW_TEXT,
    URL,
    ESCAPE,
    LINE_BREAK,
};

// A frame is something open: a format is named as its token
typedef enum {
    IN_NOTHING,
    IN_HEADING = 100,
    IN_ROW,
    IN_GROUP,
    IN_LABEL,
    IN_LINK,
    IN_VERBATIM,
    IN_MACRO,
    IN_RAW,
} Kind;

typedef struct {
    uint8_t kind;
    uint16_t name;
} Frame;

#define MAX_DEPTH 200
#define MAX_NAME 24

typedef struct {
    uint8_t depth;
    bool at_line_start;
    Frame frames[MAX_DEPTH];
} Scanner;

static const char FORMATS[] = "*/_-#^,";

// What these macros have is no wiki
static const char *const RAWS[] = {
    "asciidoc", "code", "comment", "css", "formula", "groovy", "html", "javascript", "jira", "jython",
    "livedata", "markdown", "mermaid", "php", "plantuml", "python", "ruby", "script", "skip", "sql",
    "velocity", 0,
};

static bool is_raw(const char *name) {
    for (const char *const *raw = RAWS; *raw; raw++) {
        if (strncmp(*raw, name, strlen(*raw)) == 0 && strchr(".:", name[strlen(*raw)])) return true;
    }

    return false;
}

static uint16_t hash(const char *name) {
    uint16_t hash = 0;
    for (; *name; name++) hash = (uint16_t)(hash * 31 + (unsigned char)*name);

    return hash;
}

static void advance(TSLexer *lexer) { lexer->advance(lexer, false); }

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r'; }

static void pass_blanks(TSLexer *lexer) {
    while (is_blank(lexer->lookahead)) advance(lexer);
}

static unsigned pass_run(TSLexer *lexer, int32_t c) {
    unsigned length = 0;
    for (; lexer->lookahead == c; length++) advance(lexer);

    return length;
}

static bool pass(TSLexer *lexer, const char *word) {
    for (; *word; word++) {
        if (lexer->lookahead != *word) return false;
        advance(lexer);
    }

    return true;
}

static bool is_of_word(int32_t c) { return c > 127 || iswalnum(c); }

// The name of a macro, in lower case, and cut when it is longer than anything known
static void read_name(TSLexer *lexer, char *name) {
    unsigned length = 0;

    while (is_of_word(lexer->lookahead) || (length > 0 && lexer->lookahead < 128 && strchr("-_.:", lexer->lookahead))) {
        int32_t c = lexer->lookahead;
        if (c == 0) break;
        if (length < MAX_NAME - 1) name[length++] = c < 128 ? (char)towlower(c) : '?';
        advance(lexer);
    }

    name[length] = 0;
}

static bool is_format(Kind kind) { return kind >= BOLD && kind <= SUBSCRIPT; }

static bool is_of_line(Kind kind) { return is_format(kind) || kind == IN_HEADING || kind == IN_ROW; }

// How many frames there are without the formats
static unsigned depth_of_text(const Scanner *scanner) {
    unsigned depth = scanner->depth;
    while (depth > 0 && is_format(scanner->frames[depth - 1].kind)) depth--;

    return depth;
}

static Kind kind_of_text(const Scanner *scanner) {
    unsigned depth = depth_of_text(scanner);

    return depth > 0 ? scanner->frames[depth - 1].kind : IN_NOTHING;
}

static void close_line(Scanner *scanner) {
    while (scanner->depth > 0 && is_of_line(scanner->frames[scanner->depth - 1].kind)) scanner->depth--;
}

static bool open(Scanner *scanner, Kind kind, uint16_t name) {
    if (scanner->depth == MAX_DEPTH) return false;
    scanner->frames[scanner->depth++] = (Frame){kind, name};

    return true;
}

static bool found(TSLexer *lexer, unsigned symbol) {
    lexer->result_symbol = symbol;
    return true;
}

static bool found_here(TSLexer *lexer, unsigned symbol) {
    lexer->mark_end(lexer);
    return found(lexer, symbol);
}

static bool found_open(Scanner *scanner, TSLexer *lexer, unsigned symbol, Kind kind, uint16_t name) {
    return found(lexer, open(scanner, kind, name) ? symbol : LITERAL);
}

// Up to what is after the `}}` of a macro, whose quotes go in pairs
typedef enum { NO_MACRO, OPEN_MACRO, WHOLE_MACRO } Start;

static Start pass_start(TSLexer *lexer) {
    int32_t previous = 0;

    if (!strchr(" \t\r\n/}", lexer->lookahead < 128 ? lexer->lookahead : 'a')) return NO_MACRO;

    while (!lexer->eof(lexer)) {
        int32_t c = lexer->lookahead;
        advance(lexer);

        if (c == '~') advance(lexer);

        if (c == '"' || c == '\'') {
            while (lexer->lookahead != c) {
                if (lexer->eof(lexer)) return NO_MACRO;
                if (lexer->lookahead == '~') advance(lexer);
                advance(lexer);
            }

            advance(lexer);
        }

        if (c == '}' && lexer->lookahead == '}') {
            advance(lexer);
            return previous == '/' ? WHOLE_MACRO : OPEN_MACRO;
        }

        previous = c;
    }

    return NO_MACRO;
}

static bool is_open(const Scanner *scanner, uint16_t name) {
    for (unsigned i = 0; i < scanner->depth; i++) {
        if (scanner->frames[i].kind == IN_MACRO && scanner->frames[i].name == name) return true;
    }

    return false;
}

// Whether the macro `name` ends before the ones it is in. As a token, up to its end.
static bool pass_macro(const Scanner *scanner, TSLexer *lexer, uint16_t name, bool is_token) {
    char word[MAX_NAME];
    unsigned depth = 1;

    while (!lexer->eof(lexer)) {
        if (is_token) lexer->mark_end(lexer);

        if (lexer->lookahead != '{') {
            advance(lexer);
            continue;
        }

        if (pass_run(lexer, '{') != 2) continue;

        bool is_end = lexer->lookahead == '/';
        if (is_end) advance(lexer);

        read_name(lexer, word);
        uint16_t other = hash(word);

        if (word[0] == 0) continue;
        if (is_end && other != name && !is_token && is_open(scanner, other)) return false;
        if (other != name) continue;

        if (is_end) depth--;
        else if (pass_start(lexer) == OPEN_MACRO) depth++;

        if (depth == 0) return true;
    }

    if (is_token) lexer->mark_end(lexer);

    return false;
}

// Up to the `}}}` of a verbatim text, which can have others in it. As a token, up to its end.
static bool pass_verbatim(TSLexer *lexer, bool is_token) {
    unsigned depth = 1;

    while (!lexer->eof(lexer)) {
        if (is_token) lexer->mark_end(lexer);

        int32_t c = lexer->lookahead;
        if (c == '~') advance(lexer);

        if (c != '{' && c != '}') {
            advance(lexer);
            continue;
        }

        if (!pass(lexer, c == '{' ? "{{{" : "}}}")) continue;
        depth += c == '{' ? 1 : -1;

        if (depth == 0) return true;
    }

    return false;
}

static bool scan_macro_end(Scanner *scanner, TSLexer *lexer) {
    char word[MAX_NAME];

    advance(lexer);
    read_name(lexer, word);
    pass_blanks(lexer);

    if (!pass(lexer, "}}")) return found(lexer, LITERAL);

    for (unsigned depth = scanner->depth; depth > 0; depth--) {
        Frame frame = scanner->frames[depth - 1];

        if (frame.kind == IN_MACRO && frame.name == hash(word)) {
            scanner->depth = depth - 1;
            return found(lexer, MACRO_END);
        }
    }

    return found(lexer, LITERAL);
}

static bool scan_braces(Scanner *scanner, TSLexer *lexer) {
    char word[MAX_NAME];

    if (!pass(lexer, "{{")) return found(lexer, LITERAL);
    if (lexer->lookahead == '/') return scan_macro_end(scanner, lexer);

    if (lexer->lookahead == '{') {
        advance(lexer);
        if (pass(lexer, "}}}")) return found(lexer, VERBATIM);
        if (!pass_verbatim(lexer, false)) return found(lexer, LITERAL);
        return found_open(scanner, lexer, VERBATIM, IN_VERBATIM, 0);
    }

    read_name(lexer, word);
    uint16_t name = hash(word);
    Start start = word[0] == 0 ? NO_MACRO : pass_start(lexer);

    if (start == NO_MACRO) return found(lexer, LITERAL);
    if (start == WHOLE_MACRO) return found(lexer, VOID_MACRO);

    // One of code with nothing after it in its line is still being written, and has all that is below
    bool is_block = is_raw(word) && lexer->lookahead == '\n';

    if (!pass_macro(scanner, lexer, name, false)) {
        bool is_cut = is_block && lexer->eof(lexer);
        return is_cut ? found_open(scanner, lexer, CUT_MACRO, IN_RAW, name) : found(lexer, LONE_MACRO);
    }

    if (is_raw(word)) return found_open(scanner, lexer, RAW_MACRO, IN_RAW, name);

    return found_open(scanner, lexer, MACRO, IN_MACRO, name);
}

// What isn't wiki, or the end of its macro if there is nothing
static bool scan_raw(Scanner *scanner, TSLexer *lexer, Kind kind) {
    if (kind == IN_VERBATIM) {
        scanner->depth--;
        pass_verbatim(lexer, true);
        return found(lexer, RAW_TEXT);
    }

    char word[MAX_NAME];
    uint16_t name = scanner->frames[scanner->depth - 1].name;

    if (lexer->lookahead == '{' && pass(lexer, "{{/")) {
        read_name(lexer, word);

        if (hash(word) == name) {
            scanner->depth--;
            return found(lexer, MACRO_END);
        }
    }

    pass_macro(scanner, lexer, name, true);

    return found(lexer, RAW_TEXT);
}

// The label of a link is a text, and its target isn't. An empty line ends both.
static bool scan_link(Scanner *scanner, TSLexer *lexer) {
    bool has_label = false;
    unsigned links = 0;
    unsigned braces = 0;

    if (!pass(lexer, "[[")) return found(lexer, LITERAL);

    while (!lexer->eof(lexer)) {
        int32_t c = lexer->lookahead;
        advance(lexer);

        if (c == '~') advance(lexer);
        if (c == '{') braces++;
        if (c == '}' && braces > 0) braces--;

        if (c == '\n') {
            pass_blanks(lexer);
            if (lexer->lookahead == '\n') break;
        }

        if (c != lexer->lookahead || (c != '[' && c != ']' && c != '>')) continue;
        advance(lexer);

        if (c == '[') links++;
        if (c == '>' && links == 0 && braces == 0) has_label = true;

        if (c == ']' && links-- == 0) {
            unsigned symbol = has_label ? LABELED_LINK : LINK;
            return found_open(scanner, lexer, symbol, has_label ? IN_LABEL : IN_LINK, 0);
        }
    }

    return found(lexer, LITERAL);
}

// What is before the `||` or the `]]` of a link
static bool scan_reference(Scanner *scanner, TSLexer *lexer) {
    bool has_text = false;

    for (; !lexer->eof(lexer); has_text = true) {
        int32_t c = lexer->lookahead;
        lexer->mark_end(lexer);
        advance(lexer);

        if (c == '~') advance(lexer);
        if ((c == '|' || c == ']') && lexer->lookahead == c) break;
    }

    if (has_text) return found(lexer, REFERENCE);
    if (lexer->lookahead != ']') return false;

    advance(lexer);
    scanner->depth--;

    return found_here(lexer, LINK_END);
}

// What is open inside of a format ends with it
static bool scan_format(Scanner *scanner, TSLexer *lexer, int32_t c) {
    unsigned symbol = BOLD + (unsigned)(strchr(FORMATS, c) - FORMATS);

    for (unsigned i = depth_of_text(scanner); i < scanner->depth; i++) {
        if (scanner->frames[i].kind == symbol) return found(lexer, --scanner->depth == i ? FORMAT_END : FORMAT_CUT);
    }

    return found_open(scanner, lexer, symbol, symbol, 0);
}

static bool is_special(int32_t c) { return c < 128 && strchr("\n~\\*/_-#^,=(){[]|!>", c) != NULL; }

static bool is_of_url(int32_t c) { return c > ' ' && !(c < 128 && strchr("|,<>\"[]{}\\", c)); }

static bool scan_url(TSLexer *lexer) {
    while (is_of_url(lexer->lookahead)) {
        if (lexer->lookahead == ')') {
            lexer->mark_end(lexer);
            if (pass_run(lexer, ')') >= 3) return found(lexer, URL);
            continue;
        }

        advance(lexer);
    }

    return found_here(lexer, URL);
}

// `http://a`, `mailto:a`, `image:a` and `attach:a`. What isn't one is passed as well.
static bool pass_protocol(TSLexer *lexer) {
    char word[MAX_NAME];

    for (;;) {
        unsigned length = 0;

        for (; is_of_word(lexer->lookahead); advance(lexer)) {
            if (length < MAX_NAME - 1) word[length++] = lexer->lookahead < 128 ? (char)lexer->lookahead : '?';
        }

        word[length] = 0;
        if (length == 0 || lexer->lookahead != ':') return false;
        advance(lexer);

        bool is_known = strcmp(word, "mailto") == 0 || strcmp(word, "image") == 0 || strcmp(word, "attach") == 0;
        if (is_known && is_of_url(lexer->lookahead)) return true;
        if (lexer->lookahead == '/') return pass(lexer, "//");
    }
}

// Text goes up to anything that may be something else. `has_text` when some of it was passed already.
static bool scan_text(TSLexer *lexer, bool has_text) {
    if (has_text) lexer->mark_end(lexer);

    for (; !lexer->eof(lexer) && !is_special(lexer->lookahead); has_text = true) {
        if (!is_of_word(lexer->lookahead)) {
            advance(lexer);
        } else if (pass_protocol(lexer)) {
            return has_text ? found(lexer, PLAIN) : scan_url(lexer);
        }

        lexer->mark_end(lexer);
    }

    return has_text && found(lexer, PLAIN);
}

// `* `, `11. `, `1*. `, `; ` and `*: `
static bool is_list_item(TSLexer *lexer, unsigned *stars) {
    bool has_number = false;
    unsigned length = 0;

    for (; lexer->lookahead == '*' || lexer->lookahead == '1'; length++) {
        has_number = has_number || lexer->lookahead == '1';
        if (!has_number && stars) ++*stars;
        advance(lexer);
    }

    if (length > 0 && lexer->lookahead == '.') {
        advance(lexer);
        has_number = false;
    }

    for (; lexer->lookahead == ':' || lexer->lookahead == ';'; length++) advance(lexer);

    return length > 0 && !has_number && is_blank(lexer->lookahead);
}

// Whether the text of a paragraph goes on in this line
static bool goes_on(TSLexer *lexer) {
    pass_blanks(lexer);

    int32_t c = lexer->lookahead;
    if (c == '\n' || c == '=' || c == '|' || c == '>' || lexer->eof(lexer)) return false;
    if (c == '-') return pass_run(lexer, '-') < 4;

    if (c == '!' || c == '(') {
        advance(lexer);
        return lexer->lookahead != '!' && lexer->lookahead != '=' && lexer->lookahead != '%';
    }

    return !is_list_item(lexer, NULL);
}

static bool scan_newline(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    advance(lexer);
    lexer->mark_end(lexer);

    Kind around = kind_of_text(scanner);
    bool has_format = scanner->depth > depth_of_text(scanner);
    bool is_of_text = around == IN_ROW || (has_format && around != IN_HEADING);

    if (valid[SOFT_BREAK] && (around == IN_LABEL || (is_of_text && goes_on(lexer)))) {
        return found(lexer, SOFT_BREAK);
    }

    close_line(scanner);

    return found(lexer, NEWLINE);
}

// `|`, `|=`, `!!` and `!=`
static bool is_cell(TSLexer *lexer) {
    int32_t c = lexer->lookahead;
    if (c != '|' && c != '!') return false;
    advance(lexer);

    return c == '|' || lexer->lookahead == '!' || lexer->lookahead == '=';
}

static bool scan_cell(Scanner *scanner, TSLexer *lexer) {
    Kind around = kind_of_text(scanner);
    bool in_row = scanner->at_line_start || around == IN_ROW;
    if (!is_cell(lexer) || !in_row) return scan_text(lexer, true);

    scanner->depth = depth_of_text(scanner);
    if (around != IN_ROW) open(scanner, IN_ROW, 0);

    return found(lexer, lexer->lookahead == '=' ? HEADER : CELL);
}

static bool scan_equals(Scanner *scanner, TSLexer *lexer) {
    unsigned level = pass_run(lexer, '=');

    if (scanner->at_line_start) {
        return found_open(scanner, lexer, HEADING1 + (level > 6 ? 6 : level) - 1, IN_HEADING, 0);
    }

    if (kind_of_text(scanner) != IN_HEADING) return scan_text(lexer, true);
    scanner->depth = depth_of_text(scanner) - 1;

    return found(lexer, HEADING_END);
}

static bool scan_opening(Scanner *scanner, TSLexer *lexer) {
    advance(lexer);

    if (lexer->lookahead == '%') {
        while (!lexer->eof(lexer)) {
            int32_t c = lexer->lookahead;
            advance(lexer);
            if (c == '~') advance(lexer);
            if (c != '%' || lexer->lookahead != ')') continue;

            advance(lexer);
            pass_blanks(lexer);
            if (!scanner->at_line_start || !is_cell(lexer)) return found(lexer, PARAMETERS);

            return found_open(scanner, lexer, ROW_PARAMETERS, IN_ROW, 0);
        }

        return found(lexer, LITERAL);
    }

    if (!pass(lexer, "((")) return scan_text(lexer, true);
    lexer->mark_end(lexer);

    return found_open(scanner, lexer, GROUP, IN_GROUP, 0);
}

static bool scan_closing(Scanner *scanner, TSLexer *lexer) {
    unsigned depth = scanner->depth;
    while (depth > 0 && scanner->frames[depth - 1].kind < IN_LABEL && scanner->frames[depth - 1].kind != IN_GROUP) depth--;

    bool in_group = depth > 0 && scanner->frames[depth - 1].kind == IN_GROUP;
    if (!in_group || !pass(lexer, ")))")) return found(lexer, LITERAL);

    scanner->depth = depth - 1;

    return found_here(lexer, GROUP_END);
}

static bool scan_greater(Scanner *scanner, TSLexer *lexer) {
    if (scanner->at_line_start) return found(lexer, QUOTE);

    unsigned depth = depth_of_text(scanner);
    advance(lexer);

    if (kind_of_text(scanner) != IN_LABEL || lexer->lookahead != '>') return scan_text(lexer, true);
    advance(lexer);

    scanner->depth = depth;
    scanner->frames[depth - 1].kind = IN_LINK;

    return found_here(lexer, LABEL_END);
}

static bool scan_escape(TSLexer *lexer) {
    advance(lexer);
    if (lexer->lookahead == '\n' || lexer->eof(lexer)) return scan_text(lexer, true);
    advance(lexer);

    return found_here(lexer, ESCAPE);
}

static bool scan_inline(Scanner *scanner, TSLexer *lexer) {
    int32_t c = lexer->lookahead;

    if (c == '~') return scan_escape(lexer);
    if (c == '[') return scan_link(scanner, lexer);
    if (c == '(') return scan_opening(scanner, lexer);
    if (c == ')') return scan_closing(scanner, lexer);
    if (c == '=') return scan_equals(scanner, lexer);
    if (c == '>') return scan_greater(scanner, lexer);
    if (c == '|' || c == '!') return scan_cell(scanner, lexer);
    if (!is_special(c)) return scan_text(lexer, false);

    advance(lexer);
    if (c != lexer->lookahead || c == ']') return scan_text(lexer, true);

    if (c == '\\') {
        advance(lexer);
        return found_here(lexer, LINE_BREAK);
    }

    return scan_format(scanner, lexer, c);
}

static bool scan_line_start(Scanner *scanner, TSLexer *lexer) {
    int32_t c = lexer->lookahead;

    if (c == '-') {
        unsigned length = pass_run(lexer, '-');
        if (length > 3) return found(lexer, RULE);
        return length > 1 ? scan_format(scanner, lexer, c) : scan_text(lexer, true);
    }

    unsigned stars = 0;
    if (is_list_item(lexer, &stars)) return found(lexer, LIST_ITEM);

    return stars > 1 ? scan_format(scanner, lexer, '*') : found(lexer, LITERAL);
}

static bool scan(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    Kind around = kind_of_text(scanner);
    lexer->mark_end(lexer);

    if (valid[RAW_TEXT]) return (around == IN_RAW || around == IN_VERBATIM) && scan_raw(scanner, lexer, around);

    while (is_blank(lexer->lookahead)) lexer->advance(lexer, true);
    lexer->mark_end(lexer);

    int32_t c = lexer->lookahead;
    if (lexer->eof(lexer)) return false;
    if (c == '\n') return scan_newline(scanner, lexer, valid);
    if (valid[LINK_END] && !valid[PLAIN]) return scan_reference(scanner, lexer);

    if (!valid[PLAIN] && around == IN_RAW && c == '{') {
        scanner->depth--;
        return found(lexer, MACRO_END);
    }

    if (!valid[PLAIN] && !valid[CELL]) return false;
    if (c == '{') return scan_braces(scanner, lexer);

    bool is_line = scanner->at_line_start && c < 128 && strchr("*1:;-", c);

    return is_line ? scan_line_start(scanner, lexer) : scan_inline(scanner, lexer);
}

void *tree_sitter_xwiki_external_scanner_create(void) {
    Scanner *scanner = ts_calloc(1, sizeof(Scanner));
    scanner->at_line_start = true;

    return scanner;
}

void tree_sitter_xwiki_external_scanner_destroy(void *payload) { ts_free(payload); }

unsigned tree_sitter_xwiki_external_scanner_serialize(void *payload, char *buffer) {
    Scanner *scanner = payload;
    unsigned length = offsetof(Scanner, frames) + scanner->depth * sizeof(Frame);
    memcpy(buffer, scanner, length);

    return length;
}

void tree_sitter_xwiki_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
    Scanner *scanner = payload;
    memset(scanner, 0, sizeof(Scanner));
    scanner->at_line_start = true;

    if (length > 0) memcpy(scanner, buffer, length);
}

bool tree_sitter_xwiki_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid_symbols) {
    Scanner *scanner = payload;
    if (!scan(scanner, lexer, valid_symbols) || !valid_symbols[lexer->result_symbol]) return false;

    unsigned symbol = lexer->result_symbol;
    scanner->at_line_start = symbol == NEWLINE || symbol == GROUP;

    return true;
}
