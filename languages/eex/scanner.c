#include "_eex.h"

#define TEXT EEX_TOKENS

// Up to a `<%`, or what the tag does when there is nothing before it
static bool scan_text(TSLexer *lexer) {
    bool has_text = false;
    lexer->mark_end(lexer);
    lexer->result_symbol = TEXT;

    while (!lexer->eof(lexer)) {
        bool is_open = lexer->lookahead == '<';
        lexer->advance(lexer, false);

        if (is_open && lexer->lookahead == '%') {
            return has_text || scan_what_it_does(lexer);
        }

        lexer->mark_end(lexer);
        has_text = true;
    }

    return has_text;
}

EEX_SCANNER(eex) {
    if (valid[RECOVERING]) {
        return false;
    }

    return valid[TEXT] ? scan_text(lexer) : scan_eex(lexer, valid);
}
