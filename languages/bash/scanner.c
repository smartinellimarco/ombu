#include "bash.h"

static bool goes_on_in_dialect(Scanner *scanner, TSLexer *lexer, int32_t c) { return c == '}'; }

static bool is_of_dialect(Scanner *scanner, TSLexer *lexer, const bool *valid, bool *is_found) { return false; }

static bool is_next_of_dialect(Scanner *scanner, TSLexer *lexer, const bool *valid, bool *is_found) { return false; }

SHELL_SCANNER(bash)
