// -------------------------------------------------
// | https://github.com/tree-sitter/tree-sitter-html/blob/master/src/scanner.c
// | The Following is imported from tree-sitter-html
// | and modified to make it compatible with blade
// -------------------------------------------------
#include "tag.h"
#include "tree_sitter/parser.h"

#include <wctype.h>

enum TokenType {
    START_TAG_NAME,
    SCRIPT_START_TAG_NAME,
    STYLE_START_TAG_NAME,
    END_TAG_NAME,
    ERRONEOUS_END_TAG_NAME,
    SELF_CLOSING_TAG_DELIMITER,
    IMPLICIT_END_TAG,
    RAW_TEXT,
    COMMENT,
    BLOCK_NAME,
    CALL_NAME,
    RAW_CALL_NAME,
    RAW_NAME,
    RAW_ESCAPE,
    VALUE_CALL_NAME,
    VALUE_NAME,
    QUOTED_SPACE,
};

typedef struct {
    Array(Tag) tags;
} Scanner;

#define MAX(a, b) ((a) > (b) ? (a) : (b))

static inline void advance(TSLexer *lexer) { lexer->advance(lexer, false); }

static inline void skip(TSLexer *lexer) { lexer->advance(lexer, true); }

static unsigned serialize(Scanner *scanner, char *buffer) {
    uint16_t tag_count = scanner->tags.size > UINT16_MAX ? UINT16_MAX : scanner->tags.size;
    uint16_t serialized_tag_count = 0;

    unsigned size = sizeof(tag_count);
    memcpy(&buffer[size], &tag_count, sizeof(tag_count));
    size += sizeof(tag_count);

    for (; serialized_tag_count < tag_count; serialized_tag_count++) {
        Tag tag = scanner->tags.contents[serialized_tag_count];
        if (tag.type == CUSTOM || tag.type == X_SLOT) {
            unsigned name_length = tag.custom_tag_name.size;
            if (name_length > UINT8_MAX) {
                name_length = UINT8_MAX;
            }
            if (size + 2 + name_length >= TREE_SITTER_SERIALIZATION_BUFFER_SIZE) {
                break;
            }
            buffer[size++] = (char)tag.type;
            buffer[size++] = (char)name_length;
            strncpy(&buffer[size], tag.custom_tag_name.contents, name_length);
            size += name_length;
        } else {
            if (size + 1 >= TREE_SITTER_SERIALIZATION_BUFFER_SIZE) {
                break;
            }
            buffer[size++] = (char)tag.type;
        }
    }

    memcpy(&buffer[0], &serialized_tag_count, sizeof(serialized_tag_count));
    return size;
}

static void deserialize(Scanner *scanner, const char *buffer, unsigned length) {
    for (unsigned i = 0; i < scanner->tags.size; i++) {
        tag_free(&scanner->tags.contents[i]);
    }
    array_clear(&scanner->tags);

    if (length > 0) {
        unsigned size = 0;
        uint16_t tag_count = 0;
        uint16_t serialized_tag_count = 0;

        memcpy(&serialized_tag_count, &buffer[size], sizeof(serialized_tag_count));
        size += sizeof(serialized_tag_count);

        memcpy(&tag_count, &buffer[size], sizeof(tag_count));
        size += sizeof(tag_count);

        array_reserve(&scanner->tags, tag_count);
        if (tag_count > 0) {
            unsigned iter = 0;
            for (iter = 0; iter < serialized_tag_count; iter++) {
                Tag tag = tag_new();
                tag.type = (TagType)buffer[size++];
                if (tag.type == CUSTOM || tag.type == X_SLOT) {
                    uint16_t name_length = (uint8_t)buffer[size++];
                    array_reserve(&tag.custom_tag_name, name_length);
                    tag.custom_tag_name.size = name_length;
                    memcpy(tag.custom_tag_name.contents, &buffer[size], name_length);
                    size += name_length;
                }
                array_push(&scanner->tags, tag);
            }
            // add zero tags if we didn't read enough, this is because the
            // buffer had no more room but we held more tags.
            for (; iter < tag_count; iter++) {
                array_push(&scanner->tags, tag_new());
            }
        }
    }
}

static String scan_tag_name(TSLexer *lexer) {
    String tag_name = array_new();
    while (iswalnum(lexer->lookahead) || lexer->lookahead == '-' || lexer->lookahead == ':' || lexer->lookahead == '.') {
        array_push(&tag_name, towupper(lexer->lookahead));
        advance(lexer);
    }
    return tag_name;
}

static bool scan_comment(TSLexer *lexer) {
    if (lexer->lookahead != '-') {
        return false;
    }
    advance(lexer);
    if (lexer->lookahead != '-') {
        return false;
    }
    advance(lexer);

    unsigned dashes = 0;
    while (lexer->lookahead) {
        switch (lexer->lookahead) {
            case '-':
                ++dashes;
                break;
            case '>':
                if (dashes >= 2) {
                    lexer->result_symbol = COMMENT;
                    advance(lexer);
                    lexer->mark_end(lexer);
                    return true;
                }
            default:
                dashes = 0;
        }
        advance(lexer);
    }
    return false;
}

static void pop_tag(Scanner *scanner) {
    Tag popped_tag = array_pop(&scanner->tags);
    tag_free(&popped_tag);
}

static bool scan_implicit_end_tag(Scanner *scanner, TSLexer *lexer) {
    Tag *parent = scanner->tags.size == 0 ? NULL : array_back(&scanner->tags);

    bool is_closing_tag = false;
    if (lexer->lookahead == '/') {
        is_closing_tag = true;
        advance(lexer);
    } else {
        if (parent && tag_is_void(parent)) {
            pop_tag(scanner);
            lexer->result_symbol = IMPLICIT_END_TAG;
            return true;
        }
    }

    String tag_name = scan_tag_name(lexer);
    if (tag_name.size == 0 && !lexer->eof(lexer)) {
        array_delete(&tag_name);
        return false;
    }

    Tag next_tag = tag_for_name(tag_name);

    if (is_closing_tag) {
        // The tag correctly closes the topmost element on the stack
        if (scanner->tags.size > 0 && tag_eq(array_back(&scanner->tags), &next_tag)) {
            tag_free(&next_tag);
            return false;
        }

        // Otherwise, dig deeper and queue implicit end tags (to be nice in
        // the case of malformed HTML)
        for (unsigned i = scanner->tags.size; i > 0; i--) {
            if (scanner->tags.contents[i - 1].type == next_tag.type) {
                pop_tag(scanner);
                lexer->result_symbol = IMPLICIT_END_TAG;
                tag_free(&next_tag);
                return true;
            }
        }
    } else if (
        parent &&
        (
            !tag_can_contain(parent, &next_tag) ||
            ((parent->type == HTML || parent->type == HEAD || parent->type == BODY) && lexer->eof(lexer))
        )
    ) {
        pop_tag(scanner);
        lexer->result_symbol = IMPLICIT_END_TAG;
        tag_free(&next_tag);
        return true;
    }

    tag_free(&next_tag);
    return false;
}

static bool scan_start_tag_name(Scanner *scanner, TSLexer *lexer) {
    String tag_name = scan_tag_name(lexer);
    if (tag_name.size == 0) {
        array_delete(&tag_name);
        return false;
    }

    Tag tag = tag_for_name(tag_name);
    array_push(&scanner->tags, tag);
    switch (tag.type) {
        case SCRIPT:
            lexer->result_symbol = SCRIPT_START_TAG_NAME;
            break;
        case STYLE:
            lexer->result_symbol = STYLE_START_TAG_NAME;
            break;
        default:
            lexer->result_symbol = START_TAG_NAME;
            break;
    }
    return true;
}

static bool scan_end_tag_name(Scanner *scanner, TSLexer *lexer) {
    String tag_name = scan_tag_name(lexer);

    if (tag_name.size == 0) {
        array_delete(&tag_name);
        return false;
    }

    Tag tag = tag_for_name(tag_name);
    if (scanner->tags.size > 0 && tag_eq(array_back(&scanner->tags), &tag)) {
        pop_tag(scanner);
        lexer->result_symbol = END_TAG_NAME;
    } else {
        lexer->result_symbol = ERRONEOUS_END_TAG_NAME;
    }

    tag_free(&tag);
    return true;
}

static bool scan_self_closing_tag_delimiter(Scanner *scanner, TSLexer *lexer) {
    advance(lexer);
    if (lexer->lookahead == '>') {
        advance(lexer);
        if (scanner->tags.size > 0) {
            pop_tag(scanner);
            lexer->result_symbol = SELF_CLOSING_TAG_DELIMITER;
        }
        return true;
    }
    return false;
}

// The directives with a rule of their own in the grammar.
static const char *const KNOWN[] = {
    "after",      "append",   "assets",       "auth",   "before",      "break",   "can",      "canany",
    "cannot",     "case",     "continue",     "default", "discord",    "empty",   "env",      "error",
    "feature",    "finished", "for",          "foreach", "forelse",    "fragment", "guest",   "hasSection",
    "if",         "isset",    "microsoftTeams", "once", "overwrite",   "persist", "php",      "prepend",
    "prependOnce", "production", "push",      "pushIf", "pushOnce",    "script",  "section",  "sectionMissing",
    "setup",      "show",     "slack",        "stop",   "story",       "success", "switch",   "task",
    "telegram",   "teleport", "unless",       "verbatim", "volt",      "while",
};

static bool is_letter(int32_t c) {
    return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == '_';
}

static bool is_known(const char *name) {
    if (strncmp(name, "else", 4) == 0 || strncmp(name, "end", 3) == 0) {
        return true;
    }

    for (unsigned i = 0; i < sizeof(KNOWN) / sizeof(KNOWN[0]); i++) {
        if (strcmp(name, KNOWN[i]) == 0) {
            return true;
        }
    }

    return false;
}

// The ones that are what they write.
static const char *const VALUES[] = {"entangle", "js", "json", "lang", "this"};

static bool is_value(const char *name) {
    for (unsigned i = 0; i < sizeof(VALUES) / sizeof(VALUES[0]); i++) {
        if (strcmp(name, VALUES[i]) == 0) {
            return true;
        }
    }

    return false;
}

static void read_name(TSLexer *lexer, char *name, unsigned room) {
    unsigned size = 0;

    while (is_letter(lexer->lookahead) && size < room - 1) {
        name[size++] = (char)lexer->lookahead;
        advance(lexer);
    }

    name[size] = 0;
}

static bool is_called(TSLexer *lexer) {
    while (lexer->lookahead == ' ' || lexer->lookahead == '\t') {
        advance(lexer);
    }

    return lexer->lookahead == '(';
}

// Whether the text of a script or a style ends here, at its closing tag or at some PHP. It goes on over what
// it reads to know.
static bool raw_text_ends(TSLexer *lexer, const char *close) {
    if (lexer->lookahead == '{') {
        advance(lexer);

        if (lexer->lookahead != '!') {
            return lexer->lookahead == '{';
        }

        advance(lexer);

        return lexer->lookahead == '!';
    }

    while (*close && towupper(lexer->lookahead) == *close) {
        advance(lexer);
        close++;
    }

    return !*close || lexer->lookahead == '?';
}

static bool raw_directive(TSLexer *lexer, const char *name, bool escaped) {
    lexer->mark_end(lexer);

    if (escaped) {
        lexer->result_symbol = RAW_ESCAPE;
        return true;
    }

    bool called = is_called(lexer);

    if (is_value(name)) {
        lexer->result_symbol = called ? VALUE_CALL_NAME : VALUE_NAME;
    } else {
        lexer->result_symbol = called ? RAW_CALL_NAME : RAW_NAME;
    }

    return strcmp(name, "php") != 0;
}

// What is in a script or a style: its text, or a directive when it starts here. A `@` after a letter is the
// one of an address, and `@@media` is what writes `@media`.
static bool scan_raw(Scanner *scanner, TSLexer *lexer) {
    if (scanner->tags.size == 0) {
        return false;
    }

    const char *close = array_back(&scanner->tags)->type == SCRIPT ? "</SCRIPT" : "</STYLE";
    bool in_word = false;
    bool any = false;

    lexer->mark_end(lexer);

    while (!lexer->eof(lexer)) {
        int32_t first = lexer->lookahead;

        if (first == '@' && !in_word) {
            char name[64];

            advance(lexer);

            bool escaped = lexer->lookahead == '@';

            if (escaped) {
                advance(lexer);
            }

            read_name(lexer, name, sizeof(name));

            if (escaped || is_known(name) || is_value(name)) {
                if (!any) {
                    return raw_directive(lexer, name, escaped);
                }

                break;
            }
        } else if (first == '<' || first == '{') {
            if (raw_text_ends(lexer, close)) {
                break;
            }
        } else {
            advance(lexer);
        }

        in_word = is_letter(first);
        any = true;
        lexer->mark_end(lexer);
    }

    lexer->result_symbol = RAW_TEXT;

    return any;
}

// Whether the `@end` of a directive is further on. It is slow, as it can read the whole file.
static bool ends(TSLexer *lexer, const char *name) {
    while (!lexer->eof(lexer)) {
        if (lexer->lookahead != '@') {
            advance(lexer);
            continue;
        }

        advance(lexer);

        const char *end = "end";
        const char *rest = name;

        while (*end && lexer->lookahead == *end) {
            advance(lexer);
            end++;
        }

        while (!*end && *rest && lexer->lookahead == *rest) {
            advance(lexer);
            rest++;
        }

        if (!*end && !*rest && !is_letter(lexer->lookahead)) {
            return true;
        }
    }

    return false;
}

static bool scan_directive(TSLexer *lexer, const bool *valid_symbols) {
    char name[64];

    advance(lexer);
    read_name(lexer, name, sizeof(name));

    if (!*name || is_known(name)) {
        return false;
    }

    lexer->mark_end(lexer);

    bool called = is_called(lexer);

    if (is_value(name) && valid_symbols[VALUE_NAME]) {
        lexer->result_symbol = called ? VALUE_CALL_NAME : VALUE_NAME;
        return true;
    }

    if (valid_symbols[BLOCK_NAME] && ends(lexer, name)) {
        lexer->result_symbol = BLOCK_NAME;
        return true;
    }

    lexer->result_symbol = CALL_NAME;

    return called && valid_symbols[CALL_NAME];
}

static bool scan(Scanner *scanner, TSLexer *lexer, const bool *valid_symbols) {
    // An element that is only its tag ends where its tag does. In a recovery every token is valid.
    if (valid_symbols[IMPLICIT_END_TAG] && !valid_symbols[START_TAG_NAME] && scanner->tags.size > 0 &&
        tag_is_void(array_back(&scanner->tags))) {
        pop_tag(scanner);
        lexer->result_symbol = IMPLICIT_END_TAG;
        return true;
    }

    if (valid_symbols[RAW_TEXT] && !valid_symbols[START_TAG_NAME] && !valid_symbols[END_TAG_NAME]) {
        return scan_raw(scanner, lexer);
    }

    if (valid_symbols[QUOTED_SPACE] && !valid_symbols[START_TAG_NAME] && iswspace(lexer->lookahead)) {
        while (iswspace(lexer->lookahead)) {
            advance(lexer);
        }

        lexer->result_symbol = QUOTED_SPACE;
        return true;
    }

    while (iswspace(lexer->lookahead)) {
        skip(lexer);
    }

    switch (lexer->lookahead) {
        case '@':
            if (valid_symbols[BLOCK_NAME] || valid_symbols[CALL_NAME] || valid_symbols[VALUE_NAME]) {
                return scan_directive(lexer, valid_symbols);
            }
            break;

        case '<':
            lexer->mark_end(lexer);
            advance(lexer);

            if (lexer->lookahead == '!') {
                advance(lexer);
                return scan_comment(lexer);
            }

            if (valid_symbols[IMPLICIT_END_TAG]) {
                return scan_implicit_end_tag(scanner, lexer);
            }
            break;

        case '\0':
            if (valid_symbols[IMPLICIT_END_TAG]) {
                return scan_implicit_end_tag(scanner, lexer);
            }
            break;

        case '/':
            if (valid_symbols[SELF_CLOSING_TAG_DELIMITER]) {
                return scan_self_closing_tag_delimiter(scanner, lexer);
            }
            break;

        default:
            if ((valid_symbols[START_TAG_NAME] || valid_symbols[END_TAG_NAME]) && !valid_symbols[RAW_TEXT]) {
                return valid_symbols[START_TAG_NAME] ? scan_start_tag_name(scanner, lexer)
                                                     : scan_end_tag_name(scanner, lexer);
            }
    }

    return false;
}

void *tree_sitter_blade_external_scanner_create() {
    Scanner *scanner = (Scanner *)ts_calloc(1, sizeof(Scanner));
    return scanner;
}

bool tree_sitter_blade_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid_symbols) {
    Scanner *scanner = (Scanner *)payload;
    return scan(scanner, lexer, valid_symbols);
}

unsigned tree_sitter_blade_external_scanner_serialize(void *payload, char *buffer) {
    Scanner *scanner = (Scanner *)payload;
    return serialize(scanner, buffer);
}

void tree_sitter_blade_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
    Scanner *scanner = (Scanner *)payload;
    deserialize(scanner, buffer, length);
}

void tree_sitter_blade_external_scanner_destroy(void *payload) {
    Scanner *scanner = (Scanner *)payload;
    for (unsigned i = 0; i < scanner->tags.size; i++) {
        tag_free(&scanner->tags.contents[i]);
    }
    array_delete(&scanner->tags);
    ts_free(scanner);
}
