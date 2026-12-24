#include "_eex.h"

EEX_SCANNER(heex) { return !valid[RECOVERING] && scan_eex(lexer, valid); }
