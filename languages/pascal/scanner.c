#include "tree_sitter/alloc.h"
#include "tree_sitter/parser.h"

#include <string.h>
#include <wctype.h>

// The conditionals of the compiler, `{$ifdef}`, which can be anywhere; the words that a declaration has after
// it, `virtual`, which are names anywhere else; and if a procedure has a body.

enum {
    DIRECTIVE,
    IF,
    ELSE,
    ENDIF,
    REST_START,
    REST_END,
    ITEM_START,
    DEFINITION_START,
    ARM_START,
    ROUTINE_ATTRIBUTES,
    MODIFIER,
    FORWARD,
    EXTERNAL,
    INCLUDED_VALUE,
    SHIFT_RIGHT,
    NO_BODY,
    ASM_NEWLINE,
    STRING_CONTENT,
    RECOVERING,
};

// Where the scanner is in each open conditional: every branch is read, as a body or as what it is in the
// middle of, or only the first one is
enum { EVERY_BRANCH, BODIES, FIRST_BRANCH, REST_STARTS, REST };

#define MAX_DEPTH 64
#define MAX_WORD 24
#define MAX_NESTED 64
// How far a conditional, and what follows the heading of a procedure, are looked at
#define MAX_AHEAD 16384

typedef struct {
    uint8_t depth;
    uint8_t open[MAX_DEPTH];
} Scanner;

typedef struct {
    char text[MAX_WORD];
} Word;

static const char *const MODIFIERS[] = {
    "abstract", "alias", "assembler", "cdecl", "compilerproc", "cppdecl", "cvar", "default", "deprecated", "dispid",
    "dynamic", "enumerator", "experimental", "export", "far", "final", "forward", "hardfloat", "inline", "interrupt",
    "iocheck", "library", "local", "message", "mwpascal", "near", "nodefault", "noinline", "noreturn", "nostackframe",
    "oldfpccall", "overload", "override", "pascal", "platform", "public", "register", "reintroduce", "rtlproc",
    "safecall", "saveregisters", "softfloat", "static", "stdcall", "stored", "syscall", "unimplemented", "unsafe",
    "varargs", "vectorcall", "virtual", "weakexternal", "winapi", "ms_abi_cdecl", "ms_abi_default", "sysv_abi_cdecl",
    "sysv_abi_default", "external", NULL,
};

// The ones that say something more
static const char *const WITH_VALUE[] = {"alias", "deprecated", "dispid", "enumerator", "external", "message",
                                         "public", "syscall", "weakexternal", NULL};

static const char *const ROUTINES[] = {"constructor", "destructor", "function", "operator", "procedure", NULL};

// What can be before the first word of a procedure
static const char *const BEFORE_ROUTINE[] = {";", "class", "generic", "implementation", "interface", "private",
                                             "protected", "public", "published", "]", "", NULL};

static const char *const OPENS[] = {"asm", "begin", "case", "record", "repeat", "try", NULL};

// They are types with an `end` when they are after a `=`
static const char *const OPENS_TYPE[] = {"class", "cppclass", "dispinterface", "interface", "objccategory",
                                         "objcclass", "objcprotocol", "object", NULL};

static const char *const STARTS_SECTION[] = {"class", "const", "function", "procedure", "resourcestring", "threadvar",
                                             "type", "var", NULL};

static const char *const SECTIONS[] = {"finalization", "implementation", "initialization", NULL};

static bool is_one_of(const Word *word, const char *const *words) {
    for (; *words; words++) {
        if (strcmp(word->text, *words) == 0) {
            return true;
        }
    }

    return false;
}

static bool is(const Word *word, const char *text) { return strcmp(word->text, text) == 0; }

static bool starts_word(int32_t c) { return iswalpha(c) || c == '_'; }

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r' || c == '\n' || c == '\f' || c == 0xfeff; }

static void next(TSLexer *lexer) { lexer->advance(lexer, false); }

static Word read_word(TSLexer *lexer) {
    Word word = {{0}};
    unsigned length = 0;

    while (iswalnum(lexer->lookahead) || lexer->lookahead == '_') {
        if (length < MAX_WORD - 1) {
            word.text[length++] = (char)towlower(lexer->lookahead);
        }

        next(lexer);
    }

    return word;
}

static void skip_until(TSLexer *lexer, int32_t end) {
    while (lexer->lookahead != end && !lexer->eof(lexer)) {
        next(lexer);
    }

    next(lexer);
}

// Up to the `*)`, from inside of it
static void skip_starred(TSLexer *lexer) {
    while (!lexer->eof(lexer)) {
        bool star = lexer->lookahead == '*';

        next(lexer);

        if (star && lexer->lookahead == ')') {
            next(lexer);
            return;
        }
    }
}

enum { NOT_CONDITIONAL, INCLUDES, OPENS_CONDITIONAL, GOES_ON, ENDS_CONDITIONAL };

// From the `$` of a directive to its end
static int read_directive(TSLexer *lexer, bool starred) {
    next(lexer);

    Word word = read_word(lexer);

    if (starred) {
        skip_starred(lexer);
    } else {
        skip_until(lexer, '}');
    }

    if (is(&word, "if") || is(&word, "ifdef") || is(&word, "ifndef") || is(&word, "ifopt")) {
        return OPENS_CONDITIONAL;
    }

    if (is(&word, "else") || is(&word, "elseif") || is(&word, "elifdef") || is(&word, "elifndef")) {
        return GOES_ON;
    }

    if (is(&word, "endif") || is(&word, "ifend")) {
        return ENDS_CONDITIONAL;
    }

    return is(&word, "i") || is(&word, "include") ? INCLUDES : NOT_CONDITIONAL;
}

enum { A_WORD, A_SIGN, A_DIRECTIVE, THE_END };

typedef struct {
    int kind;
    int directive;
    // Of a word, or the sign
    Word word;
} Token;

// The next one, over blanks and comments. A string is a sign.
static Token read_token(TSLexer *lexer) {
    Token token = {.kind = A_SIGN};

    for (;;) {
        while (is_blank(lexer->lookahead)) {
            next(lexer);
        }

        int32_t c = lexer->lookahead;

        if (lexer->eof(lexer)) {
            token.kind = THE_END;
            return token;
        }

        if (starts_word(c)) {
            token.kind = A_WORD;
            token.word = read_word(lexer);
            return token;
        }

        next(lexer);

        if (c == '{' || (c == '(' && lexer->lookahead == '*')) {
            if (c == '(') {
                next(lexer);
            }

            if (lexer->lookahead == '$') {
                token.kind = A_DIRECTIVE;
                token.directive = read_directive(lexer, c == '(');
                return token;
            }

            if (c == '(') {
                skip_starred(lexer);
            } else {
                skip_until(lexer, '}');
            }

            continue;
        }

        if (c == '/' && lexer->lookahead == '/') {
            skip_until(lexer, '\n');
            continue;
        }

        if (c == '\'') {
            skip_until(lexer, '\'');
        } else if (c == ':' && lexer->lookahead == '=') {
            next(lexer);
            token.word.text[1] = '=';
        } else if (iswdigit(c)) {
            read_word(lexer);
            c = '0';
        } else if (c == '&') {
            read_word(lexer);
        }

        token.word.text[0] = c < 128 ? (char)c : '?';

        return token;
    }
}

// The branches of a nested conditional that are left, after its `{$else}`
static void skip_rest(TSLexer *lexer) {
    for (int depth = 1; depth > 0;) {
        Token token = read_token(lexer);

        if (token.kind == THE_END) {
            return;
        }

        if (token.kind == A_DIRECTIVE) {
            depth += (token.directive == OPENS_CONDITIONAL) - (token.directive == ENDS_CONDITIONAL);
        }
    }
}

// From inside of an `asm`, over its `end`. A label can have that name: `@@end`.
static void skip_asm(TSLexer *lexer) {
    Token before = {0};
    Token token = read_token(lexer);

    while (token.kind != THE_END && (!is(&token.word, "end") || is(&before.word, "@"))) {
        before = token;
        token = read_token(lexer);
    }
}

// If a branch of a conditional of an `asm` has the `end` of it. Looking from the end of the `{$if}`.
static bool has_end_of_asm(TSLexer *lexer) {
    Token before = {0};

    for (int depth = 1; depth > 0;) {
        Token token = read_token(lexer);

        if (token.kind == THE_END || (depth == 1 && is(&token.word, "end") && !is(&before.word, "@"))) {
            return true;
        }

        if (token.kind == A_DIRECTIVE) {
            depth += (token.directive == OPENS_CONDITIONAL) - (token.directive == ENDS_CONDITIONAL);
        }

        before = token;
    }

    return false;
}

typedef struct {
    // What is after each branch is as it was before it
    bool balanced;
    // Each one ends with a `;`
    bool ended;
    // Each one is some elements of a list, with the `,` that is before or after
    bool listed;
    // Each one is some arms of a `case`
    bool arms;
    // The first one starts a section, and what the others have would be of it
    bool mixed;
    // Each one has one body more than its procedures
    bool bodies;
    // A procedure of one has no body
    bool bodyless;
    bool has_else;
} Branches;

// Looking from the end of an `{$if}`
static Branches read_branches(TSLexer *lexer) {
    Branches all = {.balanced = true, .ended = true, .listed = true, .arms = true, .bodies = true};
    char opened[MAX_NESTED];
    int depth = 0;
    int inside = 0;
    int routines = 0;
    int bodies = 0;
    bool in_section = false;
    bool with_handlers = false;
    // If the first item has a label
    enum { UNKNOWN, LABELED, NOT_LABELED } label = UNKNOWN;
    Word first = {{0}};
    Word last = {{0}};

    for (int left = MAX_AHEAD; left > 0; left--) {
        Token token = read_token(lexer);

        // The last branch is still being written
        if (token.kind == THE_END) {
            return all;
        }

        if (token.kind == A_DIRECTIVE) {
            if (token.directive == OPENS_CONDITIONAL) {
                inside++;
            } else if (inside > 0 && token.directive == GOES_ON) {
                skip_rest(lexer);
                inside--;
            } else if (inside > 0 && token.directive == ENDS_CONDITIONAL) {
                inside--;
            } else if (token.directive > INCLUDES) {
                bool empty = first.text[0] == 0;

                all.balanced = all.balanced && depth == 0;
                all.ended = all.ended && (empty || is(&last, ";"));
                all.listed = all.listed && (empty || is(&first, ",") || is(&last, ","));
                all.arms = all.arms && (empty || label == LABELED);
                all.mixed = all.mixed || (in_section && !empty && !is_one_of(&first, STARTS_SECTION));
                all.mixed = all.mixed || (all.has_else && !empty && is(&first, "on") != with_handlers);
                with_handlers = is(&first, "on");
                in_section = in_section || is_one_of(&first, STARTS_SECTION);
                all.bodies = all.bodies && bodies == routines + 1;
                all.bodyless = all.bodyless || bodies < routines;

                if (token.directive == ENDS_CONDITIONAL) {
                    return all;
                }

                all.has_else = true;
                depth = 0;
                routines = 0;
                bodies = 0;
                label = UNKNOWN;
                first = last = (Word){{0}};
            }

            continue;
        }

        Word word = token.word;

        if (first.text[0] == 0) {
            first = word;

            if (is(&word, "else")) {
                all.ended = false;
            }
        }

        if (label == UNKNOWN && depth == 0 && (is(&word, ":") || is(&word, ":=") || is(&word, ";"))) {
            label = is(&word, ":") ? LABELED : NOT_LABELED;
        }

        bool in_type = is(&last, "=") || is(&last, "packed") || is(&last, "bitpacked");
        char open = 0;

        if (is(&word, "(") || is(&word, "[")) {
            open = word.text[0];
        } else if (is(&word, "case")) {
            // The one of a record has no `end`
            bool of_record = depth > 0 && (opened[depth - 1] == 'r' || opened[depth - 1] == '(');
            open = of_record ? 0 : 'c';
        } else if (is_one_of(&word, OPENS)) {
            open = word.text[0];
        } else if (is_one_of(&word, OPENS_TYPE) && in_type) {
            // `class;`, `class of A` and `class(A);` have no `end`
            while (is_blank(lexer->lookahead)) {
                next(lexer);
            }

            if (lexer->lookahead == '(') {
                skip_until(lexer, ')');
            }

            while (is_blank(lexer->lookahead)) {
                next(lexer);
            }

            if (lexer->lookahead != ';') {
                open = 'r';
            }
        } else if (is(&word, "of") && is(&last, "class") && depth > 0) {
            depth--;
        }

        if (depth == 0 && is_one_of(&word, ROUTINES) && is_one_of(&last, BEFORE_ROUTINE)) {
            routines++;
        } else if (depth == 0 && (is(&word, "forward") || is(&word, "external")) && routines > 0) {
            routines--;
        }

        if (is(&word, "asm")) {
            skip_asm(lexer);

            open = 0;
            bodies += depth == 0;
            word = (Word){"end"};
        } else if (open) {
            if (depth == MAX_NESTED) {
                all.balanced = false;
                return all;
            }

            opened[depth++] = open;
        } else if (is(&word, "end") || is(&word, "until") || is(&word, ")") || is(&word, "]")) {
            if (depth == 0) {
                all.balanced = false;
            } else {
                depth--;
                bodies += depth == 0 && opened[0] == 'b' && is(&word, "end");
            }
        }

        last = word;
    }

    all.balanced = false;

    return all;
}

static bool has_open(const Scanner *scanner, uint8_t mode) {
    for (unsigned i = 0; i < scanner->depth; i++) {
        if (scanner->open[i] == mode) {
            return true;
        }
    }

    return false;
}

static uint8_t mode_of(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    if (has_open(scanner, REST)) {
        return EVERY_BRANCH;
    }

    if (valid[ASM_NEWLINE]) {
        return has_end_of_asm(lexer) ? FIRST_BRANCH : EVERY_BRANCH;
    }

    Branches branches = read_branches(lexer);

    if (!branches.has_else) {
        return EVERY_BRANCH;
    }

    if (!branches.balanced) {
        return FIRST_BRANCH;
    }

    if (valid[IF] && branches.bodies && branches.ended) {
        return BODIES;
    }

    if (valid[ARM_START] && !valid[ITEM_START]) {
        return branches.ended && branches.arms ? EVERY_BRANCH : FIRST_BRANCH;
    }

    if (branches.ended && !branches.mixed && valid[ITEM_START] && !(valid[DEFINITION_START] && branches.bodyless)) {
        return EVERY_BRANCH;
    }

    return branches.listed && !valid[ITEM_START] ? EVERY_BRANCH : FIRST_BRANCH;
}

static bool scan_directive(Scanner *scanner, TSLexer *lexer, const bool *valid, bool starred) {
    int directive = read_directive(lexer, starred);
    uint8_t *open = scanner->depth > 0 ? &scanner->open[scanner->depth - 1] : NULL;

    lexer->result_symbol = DIRECTIVE;

    if (directive == OPENS_CONDITIONAL && scanner->depth < MAX_DEPTH) {
        lexer->mark_end(lexer);

        uint8_t mode = mode_of(scanner, lexer, valid);

        scanner->open[scanner->depth++] = mode;

        if (mode == BODIES) {
            lexer->result_symbol = IF;
        }

        return true;
    }

    if (directive == GOES_ON && open && *open == FIRST_BRANCH) {
        // The marker is before the directive, and has no width
        *open = REST_STARTS;
        lexer->result_symbol = REST_START;

        return true;
    }

    lexer->mark_end(lexer);

    if (directive == INCLUDES && valid[INCLUDED_VALUE] && !valid[ITEM_START] && !valid[RECOVERING]) {
        Token after = read_token(lexer);

        if (is(&after.word, ";") || is(&after.word, ",") || is(&after.word, ")") || is(&after.word, "]")) {
            lexer->result_symbol = INCLUDED_VALUE;
        }

        return true;
    }

    if (directive == GOES_ON && open) {
        if (*open == REST_STARTS) {
            *open = REST;
        } else if (*open == BODIES && valid[ELSE]) {
            lexer->result_symbol = ELSE;
        }
    } else if (directive == ENDS_CONDITIONAL && open) {
        if (*open == REST) {
            lexer->result_symbol = REST_END;
        } else if (*open == BODIES && valid[ENDIF]) {
            lexer->result_symbol = ENDIF;
        }

        scanner->depth--;
    }

    return true;
}

// From the `>`. After the one of `TList<TList<A>>` there can be a `(` too, but not a blank before it.
static bool scan_shift_right(TSLexer *lexer, bool after_blank) {
    next(lexer);

    if (lexer->lookahead != '>') {
        return false;
    }

    next(lexer);
    lexer->mark_end(lexer);
    lexer->result_symbol = SHIFT_RIGHT;

    while (is_blank(lexer->lookahead)) {
        next(lexer);
    }

    int32_t c = lexer->lookahead;

    return iswalnum(c) || c == '_' || c == '$' || c == '@' || c == '%' || c == '-' || (c == '(' && after_blank);
}

static bool is_string_next(TSLexer *lexer) {
    Token token = read_token(lexer);

    return is(&token.word, "'");
}

// `virtual;`, `message WM_PAINT;` and `stdcall overload;`, but `Name: string` and `Default(1)`
static bool is_modifier(TSLexer *lexer, const Word *word, bool starts_item) {
    if (!is_one_of(word, MODIFIERS)) {
        return false;
    }

    Token after = read_token(lexer);

    // `public name 'a';`, but in a class `public Name: string;`
    if (is(word, "public")) {
        return is(&after.word, ";") || (is(&after.word, "name") && is_string_next(lexer));
    }

    if (after.kind == A_DIRECTIVE || after.kind == THE_END || is(&after.word, ";")) {
        return true;
    }

    if (is(word, "alias")) {
        return is(&after.word, ":");
    }

    // objcclass external (NSObject)
    if (is(word, "external") && is(&after.word, "(")) {
        return true;
    }

    if (after.kind == A_WORD) {
        return is_one_of(word, WITH_VALUE) || (is_one_of(&after.word, MODIFIERS) && !is(&after.word, "public"));
    }

    // At the end of a list: `(a, b deprecated)`, `[public, alias: 'a']`
    if (is(&after.word, ")") || is(&after.word, "]")) {
        return true;
    }

    // `a: procedure cdecl = nil`
    if (is(&after.word, "=")) {
        return !starts_item || is(word, "cdecl") || is(word, "stdcall");
    }

    return is_one_of(word, WITH_VALUE) && (is(&after.word, "'") || is(&after.word, "0") || is(&after.word, "$"));
}

// If what follows some attributes is a procedure. From the `[`.
static bool are_of_routine(TSLexer *lexer) {
    int depth = 0;

    for (int left = MAX_AHEAD; left > 0; left--) {
        Token token = read_token(lexer);

        if (is(&token.word, "[") || is(&token.word, "(")) {
            depth++;
        } else if (is(&token.word, "]") || is(&token.word, ")")) {
            depth--;
        } else if (depth == 0) {
            return is(&token.word, "class") || is(&token.word, "generic") || is_one_of(&token.word, ROUTINES);
        }
    }

    return false;
}

// If the heading before this word has no body
static bool has_no_body(TSLexer *lexer, Word word) {
    if (is(&word, "begin") || is(&word, "asm")) {
        return false;
    }

    for (int left = MAX_AHEAD; left > 0; left--) {
        if (is(&word, "begin") || is(&word, "asm")) {
            return false;
        }

        if (is_one_of(&word, SECTIONS)) {
            return true;
        }

        Token token = read_token(lexer);

        if (token.kind == THE_END) {
            return true;
        }

        word = token.word;
    }

    return true;
}

void *tree_sitter_pascal_external_scanner_create(void) { return ts_calloc(1, sizeof(Scanner)); }

void tree_sitter_pascal_external_scanner_destroy(void *payload) { ts_free(payload); }

unsigned tree_sitter_pascal_external_scanner_serialize(void *payload, char *buffer) {
    Scanner *scanner = payload;

    memcpy(buffer, scanner, 1 + scanner->depth);

    return 1 + scanner->depth;
}

void tree_sitter_pascal_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
    memset(payload, 0, sizeof(Scanner));

    if (length > 0) {
        memcpy(payload, buffer, length);
    }
}

bool tree_sitter_pascal_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
    Scanner *scanner = payload;
    bool recovering = valid[RECOVERING];

    // A `{$` inside of a string is no directive
    if (valid[STRING_CONTENT] && !recovering) {
        bool any = false;

        while (lexer->lookahead != '\'' && lexer->lookahead != '\n' && !lexer->eof(lexer)) {
            next(lexer);
            any = true;
        }

        lexer->result_symbol = STRING_CONTENT;

        return any;
    }

    bool after_blank = is_blank(lexer->lookahead);

    while (is_blank(lexer->lookahead)) {
        if (lexer->lookahead == '\n' && valid[ASM_NEWLINE] && !recovering) {
            next(lexer);
            lexer->result_symbol = ASM_NEWLINE;

            return true;
        }

        lexer->advance(lexer, true);
    }

    lexer->mark_end(lexer);

    int32_t c = lexer->lookahead;

    if (c == '{' || c == '(') {
        next(lexer);

        if (c == '(') {
            if (lexer->lookahead != '*') {
                return false;
            }

            next(lexer);
        }

        return lexer->lookahead == '$' && scan_directive(scanner, lexer, valid, c == '(');
    }

    if (recovering) {
        return false;
    }

    if (lexer->eof(lexer)) {
        lexer->result_symbol = NO_BODY;
        return valid[NO_BODY];
    }

    if (c == '>' && valid[SHIFT_RIGHT]) {
        return scan_shift_right(lexer, after_blank);
    }

    if (c == '[' && (valid[NO_BODY] || valid[ROUTINE_ATTRIBUTES])) {
        lexer->result_symbol = valid[NO_BODY] ? NO_BODY : ROUTINE_ATTRIBUTES;
        return are_of_routine(lexer);
    }

    if (!starts_word(c)) {
        return false;
    }

    Word word = read_word(lexer);

    if (valid[MODIFIER] && is_one_of(&word, MODIFIERS)) {
        lexer->mark_end(lexer);

        if (is_modifier(lexer, &word, valid[ITEM_START])) {
            bool external = is(&word, "external") || is(&word, "weakexternal");

            lexer->result_symbol = external ? EXTERNAL : is(&word, "forward") ? FORWARD : MODIFIER;

            return true;
        }

        return false;
    }

    lexer->result_symbol = NO_BODY;

    return valid[NO_BODY] && has_no_body(lexer, word);
}
