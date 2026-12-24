#include "tree_sitter/parser.h"

#include <wctype.h>

// The Lua of a block, up to the brace that closes it: the ones of its strings and its comments don't count.
// https://github.com/openresty/lua-nginx-module/blob/master/src/ngx_http_lua_lex.rl

enum TokenType { LUA_CODE, RECOVERY };

static void advance(TSLexer *lexer) { lexer->advance(lexer, false); }

// [==[ … ]==], from its first bracket. False when it opens none.
static bool skip_long(TSLexer *lexer) {
    unsigned level = 0;
    advance(lexer);

    while (lexer->lookahead == '=') {
        level++;
        advance(lexer);
    }

    if (lexer->lookahead != '[') return false;

    while (!lexer->eof(lexer)) {
        if (lexer->lookahead != ']') {
            advance(lexer);
            continue;
        }

        unsigned closed = 0;
        advance(lexer);

        while (lexer->lookahead == '=') {
            closed++;
            advance(lexer);
        }

        if (lexer->lookahead == ']' && closed == level) {
            advance(lexer);
            return true;
        }
    }

    return true;
}

static void skip_string(TSLexer *lexer) {
    int32_t quote = lexer->lookahead;
    advance(lexer);

    while (!lexer->eof(lexer) && lexer->lookahead != quote && lexer->lookahead != '\n') {
        if (lexer->lookahead == '\\') advance(lexer);
        advance(lexer);
    }

    if (lexer->lookahead == quote) advance(lexer);
}

static void skip_comment(TSLexer *lexer) {
    if (lexer->lookahead == '[' && skip_long(lexer)) return;

    while (!lexer->eof(lexer) && lexer->lookahead != '\n') advance(lexer);
}

bool tree_sitter_nginx_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid_symbols) {
    if (!valid_symbols[LUA_CODE] || valid_symbols[RECOVERY]) return false;

    unsigned depth = 0;
    bool has_code = false;
    lexer->result_symbol = LUA_CODE;

    while (iswspace(lexer->lookahead)) lexer->advance(lexer, true);

    while (!lexer->eof(lexer)) {
        int32_t c = lexer->lookahead;

        if (c == '}' && depth == 0) return has_code;

        if (c == '"' || c == '\'') {
            skip_string(lexer);
        } else if (c == '[') {
            skip_long(lexer);
        } else if (c == '-') {
            advance(lexer);
            if (lexer->lookahead == '-') {
                advance(lexer);
                skip_comment(lexer);
            }
        } else {
            if (c == '{') depth++;
            if (c == '}') depth--;
            advance(lexer);
        }

        if (!iswspace(c)) {
            has_code = true;
            lexer->mark_end(lexer);
        }
    }

    return false;
}

void *tree_sitter_nginx_external_scanner_create(void) { return NULL; }
void tree_sitter_nginx_external_scanner_destroy(void *payload) {}
unsigned tree_sitter_nginx_external_scanner_serialize(void *payload, char *buffer) { return 0; }
void tree_sitter_nginx_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}
