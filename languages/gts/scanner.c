#include "../../common/scanner.h"

#include "_gjs.h"

enum { RAW_TEXT = ERROR_RECOVERY + 1 };

void *tree_sitter_glimmer_typescript_external_scanner_create() { return NULL; }

void tree_sitter_glimmer_typescript_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_glimmer_typescript_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_glimmer_typescript_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}

bool tree_sitter_glimmer_typescript_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid_symbols) {
    if (valid_symbols[RAW_TEXT] && !valid_symbols[ERROR_RECOVERY]) {
        lexer->result_symbol = RAW_TEXT;
        return scan_raw_text(lexer);
    }

    return external_scanner_scan(payload, lexer, valid_symbols);
}
