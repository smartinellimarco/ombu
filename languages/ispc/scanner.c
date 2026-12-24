#define QUALIFIERS_OF_DIALECT                                                                       \
    "__regcall", "__vectorcall", "export", "noinline", "task", "uniform", "unmasked", "varying",

#define KEYWORDS_OF_DIALECT                                                                           \
    "cdo", "cfor", "cif", "cwhile", "delete", "foreach", "foreach_active", "foreach_tiled",             \
        "foreach_unique", "launch", "new", "operator", "soa", "sync", "template", "typename",

#include "_c.h"

enum { START_OF_RANGE = RECOVERING + 1 };

// The `0` of `0...n`, where `0.` would be a number
static bool scan_start_of_range(TSLexer *lexer) {
    while (is_digit(lexer->lookahead) || starts_word(lexer->lookahead)) {
        next(lexer);
    }

    lexer->mark_end(lexer);
    lexer->result_symbol = START_OF_RANGE;

    for (int dots = 0; dots < 3; dots++) {
        if (lexer->lookahead != '.') {
            return false;
        }

        next(lexer);
    }

    return true;
}

static bool scan_ispc(Conditionals *conditionals, TSLexer *lexer, const bool *valid) {
    if (valid[START_OF_RANGE] && !valid[RECOVERING]) {
        while (is_one_of(lexer, " \t\r\n")) {
            lexer->advance(lexer, true);
        }

        if (is_digit(lexer->lookahead)) {
            return scan_start_of_range(lexer);
        }
    }

    return scan_c(conditionals, lexer, valid);
}

C_SCANNER_WITH(ispc, scan_ispc)
