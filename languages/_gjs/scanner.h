// The text of a template, up to its closing tag
static bool scan_raw_text(TSLexer *lexer) {
    static const char CLOSE[] = "</template";

    for (bool any = false;; any = true) {
        unsigned matched = 0;

        lexer->mark_end(lexer);

        while (CLOSE[matched] && lexer->lookahead == CLOSE[matched]) {
            lexer->advance(lexer, false);
            matched++;
        }

        if (!CLOSE[matched] || lexer->eof(lexer)) {
            return any;
        }

        if (matched == 0) {
            lexer->advance(lexer, false);
        }
    }
}
