#include "tree_sitter/alloc.h"
#include "tree_sitter/parser.h"

#include <string.h>

enum { SETTING, SETTING_WITH_COLON, LINE, GOES_ON, END };

// Where the name of the setting starts, and how its value is up to now.
typedef struct {
    uint16_t column;
    bool starts_below;
    bool ends_in_a_slash;
    bool is_below;
} Ini;

// What a line has, from its first character.
typedef struct {
    int32_t first;
    bool has_equals;
    bool has_colon;
    bool is_section;
} IniLine;

static void ini_advance(TSLexer *lexer) { lexer->advance(lexer, false); }

static bool ini_is_blank(int32_t c) { return c == ' ' || c == '\t'; }

static bool ini_is_end(TSLexer *lexer) {
    return lexer->lookahead == '\n' || lexer->lookahead == '\r' || lexer->eof(lexer);
}

static void ini_skip(TSLexer *lexer) {
    while (ini_is_blank(lexer->lookahead) || lexer->lookahead == '\n' || lexer->lookahead == '\r') lexer->advance(lexer, true);
}

static bool ini_found(TSLexer *lexer, int symbol) {
    lexer->result_symbol = symbol;
    return true;
}

static IniLine ini_read_line(TSLexer *lexer) {
    IniLine line = {.first = lexer->lookahead};
    int32_t last = 0;

    while (!ini_is_end(lexer)) {
        int32_t c = lexer->lookahead;

        ini_advance(lexer);

        if (last == 0 || !ini_is_blank(c)) last = c;
        if ((c == '#' || c == ';') && !line.has_equals) break;
        if (c == '=') line.has_equals = true;
        if (c == ':' && !line.has_colon) line.has_colon = ini_is_blank(lexer->lookahead) || ini_is_end(lexer);
    }

    line.is_section = line.first == '[' && last == ']';

    return line;
}

// The next line that isn't blank nor a comment says whether the value goes on: one further in than the name, when it
// isn't a setting of its own. `C:\a\` ends in a `\` too.
static bool ini_goes_on(Ini *ini, TSLexer *lexer, bool joins) {
    for (;;) {
        uint32_t column = 0;

        while (lexer->lookahead == '\n' || lexer->lookahead == '\r') ini_advance(lexer);

        while (ini_is_blank(lexer->lookahead)) {
            ini_advance(lexer);
            column++;
        }

        if (lexer->eof(lexer)) return false;
        if (ini_is_end(lexer)) continue;

        if (lexer->lookahead == '#' || lexer->lookahead == ';') {
            while (!ini_is_end(lexer)) ini_advance(lexer);
            continue;
        }

        if (joins && ini->ends_in_a_slash) return true;

        IniLine line = ini_read_line(lexer);

        if (line.is_section) return false;

        bool is_deeper = column > ini->column;
        bool is_setting = line.has_equals && line.first != '-';

        return (is_deeper || ini->ends_in_a_slash) && (!is_setting || (is_deeper && ini->starts_below));
    }
}

static bool ini_read_text(Ini *ini, TSLexer *lexer) {
    ini->ends_in_a_slash = false;

    while (!ini_is_end(lexer)) {
        if (!ini_is_blank(lexer->lookahead)) {
            ini->ends_in_a_slash = lexer->lookahead == '\\';
            ini_advance(lexer);
            lexer->mark_end(lexer);
        } else {
            ini_advance(lexer);
        }
    }

    return ini_found(lexer, LINE);
}

static bool ini_scan(Ini *ini, TSLexer *lexer, const bool *valid, bool joins) {
    // All are valid in a recovery
    if (valid[SETTING] && valid[END]) return false;

    if (valid[SETTING]) {
        ini_skip(lexer);
        if (lexer->eof(lexer) || lexer->lookahead == '[' || lexer->lookahead == '#' || lexer->lookahead == ';') return false;

        *ini = (Ini){.column = (uint16_t)lexer->get_column(lexer)};
        lexer->mark_end(lexer);

        IniLine line = ini_read_line(lexer);

        return ini_found(lexer, line.has_colon && !line.has_equals ? SETTING_WITH_COLON : SETTING);
    }

    if (valid[LINE] && ini->is_below) {
        ini_skip(lexer);
        if (lexer->eof(lexer) || lexer->lookahead == '#' || lexer->lookahead == ';') return false;
        ini->is_below = false;

        return ini_read_text(ini, lexer);
    }

    if (!valid[END]) return false;

    lexer->mark_end(lexer);

    while (ini_is_blank(lexer->lookahead)) lexer->advance(lexer, valid[LINE]);

    if (!ini_is_end(lexer)) return valid[LINE] && ini_read_text(ini, lexer);

    if (valid[GOES_ON]) {
        if (valid[LINE]) ini->starts_below = true;

        if (ini_goes_on(ini, lexer, joins)) {
            ini->is_below = true;
            return ini_found(lexer, GOES_ON);
        }
    }

    return ini_found(lexer, END);
}

#define INI_SCANNER(name, joins)                                                                                    \
    void *tree_sitter_##name##_external_scanner_create(void) { return ts_calloc(1, sizeof(Ini)); }                   \
    void tree_sitter_##name##_external_scanner_destroy(void *ini) { ts_free(ini); }                                  \
    unsigned tree_sitter_##name##_external_scanner_serialize(void *ini, char *buffer) {                              \
        memcpy(buffer, ini, sizeof(Ini));                                                                           \
        return sizeof(Ini);                                                                                         \
    }                                                                                                               \
    void tree_sitter_##name##_external_scanner_deserialize(void *ini, const char *buffer, unsigned length) {         \
        if (length == sizeof(Ini)) memcpy(ini, buffer, length);                                                     \
        else memset(ini, 0, sizeof(Ini));                                                                           \
    }                                                                                                               \
    bool tree_sitter_##name##_external_scanner_scan(void *ini, TSLexer *lexer, const bool *valid) {                  \
        return ini_scan(ini, lexer, valid, joins);                                                                  \
    }
