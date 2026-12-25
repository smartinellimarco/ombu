// What a C file has that isn't C: the conditionals of the preprocessor, and names of macros where the
// grammar has no place for a name.

#include "tree_sitter/alloc.h"
#include "tree_sitter/parser.h"

#include <string.h>

enum {
    // What a word is, in the order of `MACROS`
    AFTER_BODY,
    AFTER_METHOD,
    AFTER_NAME,
    ALONE,
    AS_ACCESS,
    AS_DECLARATION,
    AS_ENUM,
    AS_PARAMETER,
    AS_SCOPE,
    AS_TYPE,
    BEFORE_INITIALIZER,
    BEFORE_METHOD,
    BEFORE_NAME,
    BEFORE_PARAMETER,
    BEFORE_POINTER,
    BEFORE_TAG,
    BEFORE_TYPE,
    IN_EXPRESSION,
    IN_IF,
    IN_LIST,
    IN_METHOD_TYPE,
    IN_PARAMETERS,
    IN_TYPE,
    WITH_BLOCK,
    WITH_BODY,

    AFTER_ARGUMENTS,
    ATTRIBUTE_START,
    LINE_END,

    // Of a conditional that holds whole items, in the order of `DIRECTIVES`
    IF,
    IFDEF,
    IFNDEF,
    ELIF,
    ELIFDEF,
    ELIFNDEF,
    ELSE,
    ENDIF,

    // Of one that cuts an item: `#if` and `#elif`, any other, and around the branches that aren't read
    LOOSE_IF,
    LOOSE_DIRECTIVE,
    REST_START,
    REST_END,

    // `#if 0`, and the lines it leaves out
    SKIPPED_IF,
    SKIPPED_GROUP,

    STRING_OF,
    TEMPLATE_START,
    RECOVERING,
    C_TOKENS,
};

static const char *const DIRECTIVES[] = {"if", "ifdef", "ifndef", "elif", "elifdef", "elifndef", "else", "endif", NULL};

// Where the scanner is in each open conditional
enum { WHOLE, FIRST_BRANCH, REST_STARTS, REST, SKIPPED };

#define MAX_DEPTH 128
#define MAX_WORD 48
// How far a conditional is looked at. What cuts a statement is shorter.
#define MAX_AHEAD 16384

typedef struct {
    uint8_t depth;
    uint8_t open[MAX_DEPTH];
} Conditionals;

typedef struct {
    char text[MAX_WORD];
    unsigned length;
    bool capitals;
    bool has_capital;
    // `read_name` went over the `:` after it
    bool with_colon;
} Word;

// `_cpp.h` defines it: those words are names in C
#ifdef C_PLUS_PLUS
#define IS_CPP true
#define IN_CPP(...) __VA_ARGS__,
#else
#define IS_CPP false
#define IN_CPP(...)
#endif

// A dialect says which ones it adds, each with its comma
#ifndef QUALIFIERS_OF_DIALECT
#define QUALIFIERS_OF_DIALECT
#endif

#ifndef KEYWORDS_OF_DIALECT
#define KEYWORDS_OF_DIALECT
#endif

// Words that are brackets, as `BEGIN` and `END`
#ifndef OPENS_OF_DIALECT
#define OPENS_OF_DIALECT
#endif

#ifndef CLOSES_OF_DIALECT
#define CLOSES_OF_DIALECT
#endif

static const char *const OPENS[] = {OPENS_OF_DIALECT NULL};
static const char *const CLOSES[] = {CLOSES_OF_DIALECT NULL};

static const char *const QUALIFIERS[] = {
    QUALIFIERS_OF_DIALECT
    "const", "constexpr", "volatile", "restrict", "__restrict", "__restrict__", "__const", "__volatile__", "_Atomic", NULL,
};

// What a function has after its parameters
static const char *const AFTER_PARAMETERS[] = {IN_CPP("final", "noexcept", "override") NULL};

static const char *const STARTS_DECLARATION[] = {
    IN_CPP("char16_t", "char32_t", "char8_t", "class", "consteval", "constinit", "decltype", "explicit",
           "typename", "virtual", "wchar_t")
    "_Bool", "__extension__", "__float128", "__forceinline", "__inline", "__inline__", "__int128", "auto", "bool",
    "char", "double", "enum", "extern", "float", "inline", "int", "long", "register", "short", "signed",
    "size_t", "static", "struct", "thread_local", "union", "unsigned", "void", NULL,
};

// They start an item, and nothing goes before them
static const char *const STARTS_ITEM[] = {
    IN_CPP("concept", "export", "friend", "namespace", "private", "protected", "public", "template", "try", "using")
    "break", "case", "continue", "default", "do", "else", "for", "goto", "if", "return", "switch", "typedef", "while",
    NULL,
};

// `int *_Nonnull`, with no name after them
static const char *const NULLABILITY[] = {
    "_Nonnull", "_Null_unspecified", "_Nullable", "absl_nonnull", "absl_nullability_unknown", "absl_nullable", NULL,
};

static const char *const CONVENTIONS[] = {
    "APIENTRY", "CALLBACK", "STDMETHODCALLTYPE", "WINAPI", "WINAPIV", "__cdecl", "__clrcall", "__fastcall",
    "__stdcall", "__thiscall", "__vectorcall", NULL,
};

static const char *const OTHER_KEYWORDS[] = {
    KEYWORDS_OF_DIALECT
    IN_CPP("and", "and_eq", "bitand", "bitor", "catch", "co_await", "co_return", "co_yield", "compl", "delete", "final",
           "mutable", "new", "noexcept", "not", "not_eq", "operator", "or", "or_eq", "override", "requires", "this", "throw",
           "xor", "xor_eq")
    "NULL", "_Alignof", "_Generic", "__alignof__", "__asm", "__asm__", "__except", "__finally", "__leave",
    "__try", "alignof", "asm", "false", "nullptr", "offsetof", "sizeof", "static_assert", "true", NULL,
};

// With what they have between brackets they are a type, wherever they are
static const char *const TYPEOF[] = {"__typeof", "__typeof__", "typeof", "typeof_unqual", NULL};

// After an `@`, in Objective-C
static const char *const STARTS_CLASS[] = {"implementation", "interface", "protocol", NULL};

// They have arguments, and say nothing of what is before them
static const char *const ATTRIBUTES[] = {"_Alignas", "__attribute", "__attribute__", "__declspec", "alignas", NULL};

static bool is_in(const char *const *words, const Word *word) {
    for (; *words; words++) {
        if (strcmp(*words, word->text) == 0) {
            return true;
        }
    }

    return false;
}

static bool is_keyword(const Word *word) {
    return is_in(QUALIFIERS, word) || is_in(STARTS_DECLARATION, word) || is_in(STARTS_ITEM, word) ||
           is_in(CONVENTIONS, word) || is_in(ATTRIBUTES, word) || is_in(OTHER_KEYWORDS, word);
}

static void next(TSLexer *lexer) { lexer->advance(lexer, false); }

static bool is_one_of(TSLexer *lexer, const char *these) {
    int32_t c = lexer->lookahead;

    return c > 0 && c < 128 && strchr(these, c);
}

static bool is_digit(int32_t c) { return c >= '0' && c <= '9'; }

static bool starts_word(int32_t c) {
    return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c == '_' || c == '$' || c > 127;
}

static Word read_word(TSLexer *lexer) {
    Word word = {.length = 0, .capitals = false};
    bool small = false;

    // `a##b` is a word too
    while (starts_word(lexer->lookahead) || is_digit(lexer->lookahead) || (word.length > 0 && lexer->lookahead == '#')) {
        int32_t c = lexer->lookahead;

        if (c >= 'a' && c <= 'z') {
            small = true;
        } else if (c >= 'A' && c <= 'Z') {
            word.capitals = true;
        }

        if (word.length < MAX_WORD - 1) {
            word.text[word.length++] = c < 128 ? (char)c : '?';
        }

        next(lexer);
    }

    word.text[word.length] = 0;
    word.has_capital = word.capitals;
    word.capitals = word.capitals && !small;

    return word;
}

// Over the rest of a line, with the ones it goes on in
static void skip_line(TSLexer *lexer) {
    while (!lexer->eof(lexer) && lexer->lookahead != '\n') {
        if (lexer->lookahead == '\\') {
            next(lexer);

            if (lexer->lookahead == '\r') {
                next(lexer);
            }
        }

        if (!lexer->eof(lexer)) {
            next(lexer);
        }
    }
}

// Over a comment, at its second character. False if it's a division.
static bool skip_comment(TSLexer *lexer) {
    if (lexer->lookahead == '/') {
        skip_line(lexer);
        return true;
    }

    if (lexer->lookahead != '*') {
        return false;
    }

    next(lexer);

    while (!lexer->eof(lexer)) {
        bool star = lexer->lookahead == '*';

        next(lexer);

        if (star && lexer->lookahead == '/') {
            next(lexer);
            break;
        }
    }

    return true;
}

// Over blanks and comments. What it answers is the lines it went over, or -1 at a division.
static int skip_blanks(TSLexer *lexer) {
    int lines = 0;

    for (;;) {
        switch (lexer->lookahead) {
        case '\n':
            lines++;
            next(lexer);
            break;
        case ' ':
        case '\t':
        case '\r':
        case '\f':
        case '\v':
        case '\\':
            next(lexer);
            break;
        case '/':
            next(lexer);

            if (!skip_comment(lexer)) {
                return -1;
            }

            break;
        default:
            return lines;
        }
    }
}

// Over a string or a character, at its quote
static void skip_quoted(TSLexer *lexer) {
    int32_t quote = lexer->lookahead;

    next(lexer);

    while (!lexer->eof(lexer) && lexer->lookahead != quote && lexer->lookahead != '\n') {
        if (lexer->lookahead == '\\') {
            next(lexer);
        }

        next(lexer);
    }

    if (lexer->lookahead == quote) {
        next(lexer);
    }
}

// Over `R"x(...)x"`, at its quote
static void skip_raw_string(TSLexer *lexer) {
    int32_t name[16];
    unsigned length = 0;

    next(lexer);

    while (length < 16 && lexer->lookahead != '(' && lexer->lookahead > ' ') {
        name[length++] = lexer->lookahead;
        next(lexer);
    }

    while (!lexer->eof(lexer)) {
        bool closes = lexer->lookahead == ')';
        unsigned at = 0;

        next(lexer);

        while (closes && at < length && lexer->lookahead == name[at]) {
            at++;
            next(lexer);
        }

        if (closes && at == length && lexer->lookahead == '"') {
            next(lexer);
            return;
        }
    }
}

static bool is_raw(const Word *word) { return word->length > 0 && word->length < 4 && word->text[word->length - 1] == 'R'; }

// Over what is between two brackets, at the first one. It answers the first letter they have inside, or none
// if the second one isn't there.
static int32_t skip_brackets(TSLexer *lexer) {
    int depth = 1;

    next(lexer);

    int32_t first = lexer->lookahead;

    for (int left = MAX_AHEAD; left > 0 && !lexer->eof(lexer); left--) {
        int32_t c = lexer->lookahead;

        if (starts_word(c) || is_digit(c)) {
            Word word = read_word(lexer);

            if (lexer->lookahead == '"' && is_raw(&word)) {
                skip_raw_string(lexer);
            } else if (lexer->lookahead == '\'' && is_digit(word.text[0])) {
                next(lexer);
            }

            continue;
        }

        if (c == '"' || c == '\'') {
            skip_quoted(lexer);
            continue;
        }

        next(lexer);

        if (c == '/') {
            skip_comment(lexer);
        } else if (c == '(' || c == '[' || c == '{') {
            depth++;
        } else if (c == ')' || c == ']' || c == '}') {
            depth--;

            if (depth == 0) {
                return first;
            }
        }
    }

    return 0;
}

typedef struct {
    bool closes;
    // `a < b, c > d` and `a < b && c > d` can be comparisons too
    bool can_be_two;
    // The `?` with no `:`
    int open_conditions;
} Angles;

// Over the arguments of a template, after the `<`
static Angles skip_angles(TSLexer *lexer) {
    Angles angles = {.closes = false};
    int depth = 1;
    int32_t last = 0;

    for (int left = MAX_AHEAD; left > 0 && !lexer->eof(lexer) && !is_one_of(lexer, ";)]}"); left--) {
        int32_t c = lexer->lookahead;

        if (starts_word(c) || is_digit(c)) {
            read_word(lexer);

            if (is_digit(c) && lexer->lookahead == '\'') {
                next(lexer);
            }
        } else if (is_one_of(lexer, "([{")) {
            if (!skip_brackets(lexer)) {
                return angles;
            }
        } else if (is_one_of(lexer, "\"'")) {
            skip_quoted(lexer);
        } else if (c == '#') {
            skip_line(lexer);
        } else {
            next(lexer);

            // `<<`, `<=`, `>=`
            bool is_sign = (c == '<' && is_one_of(lexer, "<=")) || (c == '>' && lexer->lookahead == '=');
            bool is_logical = (c == '&' || c == '|') && c == last;

            if (is_sign) {
                next(lexer);
            } else if (c == '/') {
                skip_comment(lexer);
            } else if (c == '<') {
                depth++;
            } else if (c == '>' && last != '-') {
                depth--;
            }

            angles.can_be_two = angles.can_be_two || (depth == 1 && (c == ',' || c == '?' || is_logical));

            if (depth == 1 && c == '?') {
                angles.open_conditions++;
            } else if (depth == 1 && c == ':' && lexer->lookahead == ':') {
                next(lexer);
            } else if (depth == 1 && c == ':') {
                angles.open_conditions--;
            }

            // `a < b ? c > d : e`
            if (depth == 0) {
                angles.closes = angles.open_conditions == 0;
                return angles;
            }
        }

        last = c;
    }

    return angles;
}

// `a`, `a::b` or `a<b>::c`. What it answers is its first word, or none at `a::*b` and `a::~a`.
static Word read_name(TSLexer *lexer) {
    Word first = read_word(lexer);

    for (;;) {
        if (lexer->lookahead == '<') {
            next(lexer);

            // `a << b`
            if (lexer->lookahead == '<' || !skip_angles(lexer).closes) {
                return first;
            }
        }

        if (lexer->lookahead != ':') {
            return first;
        }

        next(lexer);

        if (lexer->lookahead != ':') {
            first.with_colon = true;
            return first;
        }

        next(lexer);

        if (!starts_word(lexer->lookahead)) {
            return (Word){.length = 0};
        }

        read_word(lexer);
    }
}

// Over a directive that is read here, at its `#`. What it answers is its place in `DIRECTIVES`, or -1.
static int read_directive(TSLexer *lexer) {
    next(lexer);

    while (lexer->lookahead == ' ' || lexer->lookahead == '\t') {
        next(lexer);
    }

    Word word = read_word(lexer);

    for (int i = 0; DIRECTIVES[i]; i++) {
        if (strcmp(DIRECTIVES[i], word.text) == 0) {
            return i;
        }
    }

    return -1;
}

// Over the branches that are left of a conditional, up to its `#endif`. With `is_group` it's over one, up to the
// directive that closes it, and the end of the token is left before its line.
static void skip_branches(TSLexer *lexer, bool is_group) {
    int depth = 1;
    bool starts_line = is_group;

    while (depth > 0 && !lexer->eof(lexer)) {
        int32_t c = lexer->lookahead;

        if (c == '#' && starts_line) {
            int directive = read_directive(lexer);

            if (is_group && depth == 1 && directive > IFNDEF - IF) {
                return;
            }

            if (directive >= 0 && directive <= IFNDEF - IF) {
                depth++;
            } else if (directive == ENDIF - IF) {
                depth--;
            }

            skip_line(lexer);
        } else if (c == '/') {
            next(lexer);
            skip_comment(lexer);
            starts_line = false;
        } else {
            starts_line = c == '\n' || (starts_line && (c == ' ' || c == '\t' || c == '\r'));
            next(lexer);

            if (is_group && c == '\n') {
                lexer->mark_end(lexer);
            }
        }
    }

    if (is_group) {
        lexer->mark_end(lexer);
    }
}

// `#if 0`, looking from the end of the `if`
static bool is_never(TSLexer *lexer) {
    while (is_one_of(lexer, " \t")) {
        next(lexer);
    }

    if (lexer->lookahead != '0') {
        return false;
    }

    next(lexer);

    while (is_one_of(lexer, " \t\r")) {
        next(lexer);
    }

    return is_one_of(lexer, "\n/");
}

// Looking from an `#endif`, over the directives after it
static bool goes_on_with_else(TSLexer *lexer) {
    do {
        skip_line(lexer);
        skip_blanks(lexer);
    } while (lexer->lookahead == '#');

    Word word = read_word(lexer);

    return strcmp(word.text, "else") == 0;
}

// What goes on after them is many statements or none. After `a:` it's one.
static const char *const LABELS_OF_MANY[] = {"case", "default", "private", "protected", "public", NULL};

// If each branch of a conditional holds whole items, looking from the end of its `#if`. One that doesn't
// opens a bracket and leaves it open, or starts or ends in the middle of a statement.
static bool holds_whole_items(TSLexer *lexer) {
    int brackets = 0;
    int inside = 0;
    bool starts = true;
    bool ended = true;
    bool capitals = true;
    Word first = {.length = 0};

    skip_line(lexer);

    for (int left = MAX_AHEAD; left > 0; left--) {
        skip_blanks(lexer);

        int32_t c = lexer->lookahead;

        if (lexer->eof(lexer)) {
            return true;
        }

        if (c == '#') {
            int directive = read_directive(lexer);

            if (directive < 0) {
                skip_line(lexer);
            } else if (directive <= IFNDEF - IF) {
                inside++;
                skip_line(lexer);
            } else if (inside > 0) {
                if (directive != ENDIF - IF) {
                    skip_line(lexer);
                    skip_branches(lexer, false);
                }

                inside--;
            } else {
                if (brackets != 0 || !(ended || capitals)) {
                    return false;
                }

                if (directive == ENDIF - IF) {
                    return !goes_on_with_else(lexer);
                }

                skip_line(lexer);
                starts = true;
                ended = true;
                capitals = true;
            }

            continue;
        }

        if (starts_word(c) || is_digit(c)) {
            Word word = read_word(lexer);

            if (starts && (is_digit(c) || strcmp(word.text, "else") == 0)) {
                return false;
            }

            if (lexer->lookahead == '"' && is_raw(&word)) {
                skip_raw_string(lexer);
            } else if (lexer->lookahead == '\'' && is_digit(c)) {
                next(lexer);
            }

            brackets += is_in(OPENS, &word) - is_in(CLOSES, &word);

            if (brackets == 0) {
                if (ended) {
                    first = word;
                }

                capitals = (ended || capitals) && word.capitals;
                ended = false;
            }

            starts = false;
            continue;
        }

        if (starts && is_one_of(lexer, ")]},?=.%<>|^\"'")) {
            return false;
        }

        if (c == '"' || c == '\'') {
            skip_quoted(lexer);
            continue;
        }

        next(lexer);

        // `+ b`, `- b`, `&& b`, but `++b`, `--b` and `&b`
        if (starts && (c == '+' || c == '-') && lexer->lookahead != c) {
            return false;
        }

        if (starts && c == '&' && lexer->lookahead == c) {
            return false;
        }

        if (starts && c == ':' && lexer->lookahead != c) {
            return false;
        }

        starts = false;

        if (c == '(' || c == '[' || c == '{') {
            brackets++;
        } else if (c == ')' || c == ']' || c == '}') {
            brackets--;

            if (brackets < 0) {
                return false;
            }

            if (brackets == 0 && c == '}') {
                ended = true;
            }

            // `[[a]]` goes with what is after it
            if (brackets == 0 && c == ']') {
                ended = false;
                capitals = false;
            }
        } else if (brackets == 0) {
            ended = c == ';' || (c == ':' && lexer->lookahead != ':' && is_in(LABELS_OF_MANY, &first));
            capitals = false;
        }
    }

    return true;
}

static bool scan_directive(Conditionals *conditionals, TSLexer *lexer, const bool *valid) {
    // The branches that are left start before their first directive
    lexer->mark_end(lexer);

    int directive = read_directive(lexer);
    uint8_t *open = conditionals->depth > 0 ? &conditionals->open[conditionals->depth - 1] : NULL;
    bool is_loose = valid[RECOVERING] || !valid[IF];

    if (directive >= 0 && directive <= IFNDEF - IF && conditionals->depth < MAX_DEPTH) {
        lexer->mark_end(lexer);

        if (directive == 0 && is_never(lexer)) {
            conditionals->open[conditionals->depth++] = SKIPPED;
            lexer->result_symbol = SKIPPED_IF;

            return true;
        }

        bool whole = !is_loose && holds_whole_items(lexer);

        conditionals->open[conditionals->depth++] = whole ? WHOLE : FIRST_BRANCH;
        lexer->result_symbol = whole ? IF + directive : directive == 0 ? LOOSE_IF : LOOSE_DIRECTIVE;

        return true;
    }

    // `#define`, `#pragma`: the grammar has them between items
    if (directive < 0) {
        lexer->mark_end(lexer);
        lexer->result_symbol = LOOSE_DIRECTIVE;
        return is_loose;
    }

    if (!open && !valid[IF + directive]) {
        lexer->mark_end(lexer);
        lexer->result_symbol = directive == ELIF - IF ? LOOSE_IF : LOOSE_DIRECTIVE;

        return true;
    }

    if (!open || *open == WHOLE) {
        if (directive == ENDIF - IF && open) {
            conditionals->depth--;
        }

        lexer->mark_end(lexer);
        lexer->result_symbol = IF + directive;

        return valid[IF + directive];
    }

    if (directive == ENDIF - IF) {
        lexer->mark_end(lexer);
        lexer->result_symbol = *open == REST ? REST_END : LOOSE_DIRECTIVE;
        conditionals->depth--;

        return true;
    }

    // The `#else` of an `#if 0` is the branch that is read
    if (*open == SKIPPED) {
        *open = FIRST_BRANCH;
        lexer->mark_end(lexer);
        lexer->result_symbol = directive == ELIF - IF ? LOOSE_IF : LOOSE_DIRECTIVE;

        return true;
    }

    if (*open == FIRST_BRANCH) {
        *open = REST_STARTS;
        lexer->result_symbol = REST_START;

        return true;
    }

    *open = REST;
    lexer->mark_end(lexer);
    lexer->result_symbol = directive == ELIF - IF ? LOOSE_IF : LOOSE_DIRECTIVE;

    return true;
}

// `} __packed;`, but `typedef struct { } __pid_t;` and `typedef struct { } __Point;`
static bool is_like_attribute(const Word *word) {
    unsigned length = word->length;

    if (word->text[0] != '_' || (length > 2 && strcmp(word->text + length - 2, "_t") == 0)) {
        return false;
    }

    for (unsigned i = 0; i < length && !word->capitals; i++) {
        if (word->text[i] >= 'A' && word->text[i] <= 'Z') {
            return false;
        }
    }

    return true;
}

// What follows a macro, when it is a word
enum {
    AN_ELSE,
    AN_ITEM,        // `return`, `template`
    A_DECLARATION,  // `int a`, `b a`, `b *a`: a type and more
    A_CALL,         // `a(`
    A_MACRO,        // `FOO(`, or `FOO` and nothing else
    AN_ATTRIBUTE,   // `__foo(1);`
    A_FUNCTION_END, // `noexcept`, `override`
    SOMETHING,
    NOTHING,        // or only qualifiers
};

// `_Out_opt_`, one of Windows: https://learn.microsoft.com/en-us/cpp/code-quality/understanding-sal
static bool is_of_windows(const Word *word) {
    const char *text = word->text;

    return word->length > 3 && text[0] == '_' && text[1] >= 'A' && text[1] <= 'Z' && text[word->length - 1] == '_';
}

static bool is_like_macro(const Word *word) {
    return word->capitals || is_of_windows(word) || strncmp(word->text, "__", 2) == 0;
}

// `@` starts what Objective-C has
static bool is_end(TSLexer *lexer) { return lexer->eof(lexer) || is_one_of(lexer, "}#@"); }

// `- (void)a`, but not `->a`
static bool starts_method(TSLexer *lexer) {
    if (!is_one_of(lexer, "+-")) {
        return false;
    }

    next(lexer);

    return is_one_of(lexer, " (") || starts_word(lexer->lookahead);
}

// The `d` of `__a__ __b__ __c__ d`
static Word read_over_attributes(TSLexer *lexer) {
    Word word = read_word(lexer);

    while (strncmp(word.text, "__", 2) == 0 && !is_keyword(&word) && skip_blanks(lexer) >= 0 &&
           starts_word(lexer->lookahead)) {
        word = read_word(lexer);
    }

    return word;
}

// Looking from the first letter of the word. In `b a` the first one is the type and in `b a FOO` too, so
// what follows a macro is a declaration when it has two words of its own.
static int read_what_follows(TSLexer *lexer, const Word *macro) {
    for (;;) {
        if (!starts_word(lexer->lookahead)) {
            return NOTHING;
        }

        Word word = read_name(lexer);

        if (word.length == 0 || word.with_colon) {
            return SOMETHING;
        }

        if (is_in(STARTS_ITEM, &word)) {
            return strcmp(word.text, "else") == 0 ? AN_ELSE : AN_ITEM;
        }

        if (is_in(STARTS_DECLARATION, &word)) {
            return A_DECLARATION;
        }

        if (is_in(AFTER_PARAMETERS, &word)) {
            return A_FUNCTION_END;
        }

        if (is_in(QUALIFIERS, &word)) {
            skip_blanks(lexer);
            continue;
        }

        // `FOO operator bool()`, but `a operator+()`
        if (strcmp(word.text, "operator") == 0) {
            skip_blanks(lexer);
            return is_like_macro(macro) && starts_word(lexer->lookahead) ? A_DECLARATION : SOMETHING;
        }

        if (is_in(ATTRIBUTES, &word) && skip_blanks(lexer) >= 0 && lexer->lookahead == '(' && skip_brackets(lexer)) {
            skip_blanks(lexer);
            continue;
        }

        int lines = is_keyword(&word) ? -1 : skip_blanks(lexer);

        if (lines < 0) {
            return SOMETHING;
        }

        // Over `- (void)a` too
        if (word.capitals && (is_end(lexer) || (lines > 0 && starts_method(lexer)))) {
            return A_MACRO;
        }

        // In `(a __user *)` and `(a __user)` the macro is the second one
        if (is_one_of(lexer, "*&)") && is_like_macro(&word) && !is_like_macro(macro)) {
            return NOTHING;
        }

        // `a *b`, but `a *= b`
        if (is_one_of(lexer, "*&")) {
            next(lexer);

            if (lexer->lookahead != '=') {
                return A_DECLARATION;
            }

            next(lexer);
            return SOMETHING;
        }

        if (lexer->lookahead == '(') {
            // `FOO Class(int a) : b(a) {`, `FOO BAR(1) int a`
            int32_t first = is_like_macro(macro) || is_like_macro(&word) ? skip_brackets(lexer) : 0;

            if (first && skip_blanks(lexer) >= 0) {
                Word after = {.length = 0};

                // `FOO int (*a)[2]`
                if (first == '*' && is_one_of(lexer, "[(")) {
                    return A_DECLARATION;
                }

                if (is_like_attribute(&word) && is_one_of(lexer, ";=")) {
                    return AN_ATTRIBUTE;
                }

                if (starts_word(lexer->lookahead)) {
                    after = read_word(lexer);
                    skip_blanks(lexer);
                }

                // `FOO BAR(1) a b(`, `FOO BAR(1) a *b(`
                if (is_like_macro(&word) && after.length > 0 && !is_keyword(&after) &&
                    (lexer->lookahead == '*' || starts_word(lexer->lookahead))) {
                    return A_DECLARATION;
                }

                if (strcmp(after.text, "noexcept") == 0) {
                    skip_blanks(lexer);

                    if (lexer->lookahead == '(' && skip_brackets(lexer)) {
                        skip_blanks(lexer);
                    }
                }

                bool is_constructor = lexer->lookahead == ':' || strcmp(after.text, "requires") == 0;

                if (is_constructor || is_in(STARTS_DECLARATION, &after) || is_in(QUALIFIERS, &after)) {
                    return A_DECLARATION;
                }
            }

            return word.capitals ? A_MACRO : A_CALL;
        }

        if (!starts_word(lexer->lookahead)) {
            return SOMETHING;
        }

        Word after = read_over_attributes(lexer);

        // `FOO(1) BAR BAZ(2) {`
        while (word.capitals && after.capitals && skip_blanks(lexer) >= 0) {
            if (lexer->lookahead == '(' && skip_brackets(lexer)) {
                skip_blanks(lexer);
            }

            if (lexer->lookahead == '{') {
                return SOMETHING;
            }

            if (!starts_word(lexer->lookahead)) {
                break;
            }

            after = read_word(lexer);
        }

        // `FOO` over `BAR` over `template`
        if (word.capitals && is_in(STARTS_ITEM, &after)) {
            return A_MACRO;
        }

        bool goes_on = is_in(QUALIFIERS, &after) || is_in(STARTS_DECLARATION, &after) ||
                       is_in(CONVENTIONS, &after) || strcmp(after.text, "operator") == 0;
        bool is_sure = macro->capitals || is_of_windows(macro);
        bool is_name = !is_keyword(&after) && (is_sure || after.length == 1 || !is_like_macro(&after));

        return goes_on || is_name ? A_DECLARATION : SOMETHING;
    }
}

// `int a FOO;`, `void a(void) FOO(1) {`
static bool goes_after_name(TSLexer *lexer, const Word *macro, bool arguments) {
    if (!starts_word(lexer->lookahead)) {
        return is_one_of(lexer, ";=,{):-") || (is_like_macro(macro) && is_one_of(lexer, "[#"));
    }

    Word after = read_word(lexer);

    return arguments || after.capitals || macro->text[0] == '_' || is_in(OTHER_KEYWORDS, &after);
}

// `struct FOO a {`, `class FOO a : b`, `struct FOO(1) {`, but not `struct a b`
static bool goes_before_tag(TSLexer *lexer, const Word *macro, bool arguments) {
    if (!starts_word(lexer->lookahead)) {
        return is_like_macro(macro) && (lexer->lookahead == '[' || (lexer->lookahead == '{' && arguments));
    }

    Word name = read_name(lexer);

    if (is_keyword(&name) || skip_blanks(lexer) < 0) {
        return false;
    }

    if (!starts_word(lexer->lookahead)) {
        return is_like_macro(macro) && is_one_of(lexer, "{:");
    }

    Word after = read_word(lexer);

    if (strcmp(after.text, "final") == 0 || (after.capitals && macro->capitals)) {
        return true;
    }

    skip_blanks(lexer);

    // `struct FOO BAR a {`
    return macro->capitals && name.capitals && is_one_of(lexer, "{:");
}

// `int FOO a`, `char *FOO a`, `int FOO *a`, but not `int a FOO`
static bool goes_before_name(TSLexer *lexer, const bool *valid, const Word *macro, int32_t arguments, int lines) {
    if (is_in(NULLABILITY, macro)) {
        return true;
    }

    if (!starts_word(lexer->lookahead)) {
        // `(int __user)b`, but in `void a(int __b)` it's the name
        return (is_one_of(lexer, "*&") && !arguments) ||
               (is_one_of(lexer, ")>") && valid[IN_TYPE] && strncmp(macro->text, "__", 2) == 0);
    }

    Word name = read_name(lexer);

    if (strcmp(name.text, "operator") == 0) {
        return true;
    }

    // `int a alignas(8), b;`
    if (strcmp(name.text, "alignas") == 0) {
        return is_like_macro(macro);
    }

    if (is_in(OTHER_KEYWORDS, &name) || is_in(STARTS_ITEM, &name)) {
        return false;
    }

    // `int a` over `b;` is a line that isn't finished, and over `b()` a function
    if (lines > 0 && !is_like_macro(macro) && lexer->lookahead != '(') {
        return false;
    }

    // `int __a("b") __c(int d);`
    if (arguments == '"' && is_like_macro(macro)) {
        return true;
    }

    // `int __a(int b) __c;` and `int __a(int b) const` are functions
    if (arguments && is_in(QUALIFIERS, &name)) {
        return false;
    }

    return arguments ? is_like_macro(macro) && !is_like_macro(&name) : is_like_macro(macro) || !is_like_macro(&name);
}

// `} FOO(1);`, `} __foo;`, `} FOO a;`
static bool goes_after_body(TSLexer *lexer, const Word *macro, bool arguments) {
    return starts_word(lexer->lookahead) || (lexer->lookahead == ';' && (arguments || is_like_attribute(macro)));
}

// From inside the parentheses of `(a b, c d) => e`
static bool is_before_arrow(TSLexer *lexer) {
    int depth = 1;

    while (depth > 0 && !lexer->eof(lexer) && !is_one_of(lexer, ";{}")) {
        depth += lexer->lookahead == '(' ? 1 : lexer->lookahead == ')' ? -1 : 0;
        next(lexer);
    }

    skip_blanks(lexer);

    return depth == 0 && lexer->lookahead == '=';
}

// `(FOO int)`, `(FOO a *)`, `(FOO a)`
static bool goes_in_type(TSLexer *lexer, int follows) {
    return follows == A_DECLARATION ||
           (follows == SOMETHING && is_one_of(lexer, "),;>") && !is_before_arrow(lexer));
}

// `FOO(a) *b;`, `(FOO(a) *)`, but not `(FOO(a) * b)`
static bool goes_as_type(TSLexer *lexer, const bool *valid, const Word *macro) {
    while (is_one_of(lexer, "*&")) {
        next(lexer);
        skip_blanks(lexer);
    }

    if (!starts_word(lexer->lookahead)) {
        return is_one_of(lexer, "),;>");
    }

    Word name = read_word(lexer);

    if (is_in(QUALIFIERS, &name) || is_in(NULLABILITY, &name)) {
        return true;
    }

    if (valid[IN_EXPRESSION] || (valid[IN_PARAMETERS] && !macro->capitals)) {
        return false;
    }

    return valid[AS_DECLARATION] || (valid[BEFORE_TYPE] && !valid[IN_TYPE]);
}

// What `foo(a)` over a `bar(b)` is
static int over_a_call(TSLexer *lexer, const bool *valid, bool can_be_type) {
    // What a macro has below can be over its arguments already
    bool has_arguments = lexer->lookahead == '(';

    if (has_arguments && !skip_brackets(lexer)) {
        return -1;
    }

    int lines = skip_blanks(lexer);

    // `FOO(a *)` over `b(c);` or `b(c) {`
    if (can_be_type && is_one_of(lexer, ";{")) {
        return AS_TYPE;
    }

    if (!has_arguments) {
        return -1;
    }

    // `foo(a) bar(b)` and no more, in what a macro stands for
    while (lines == 0 && starts_word(lexer->lookahead)) {
        read_word(lexer);
        lines = skip_blanks(lexer);

        if (lexer->lookahead != '(' || !skip_brackets(lexer)) {
            return -1;
        }

        lines = skip_blanks(lexer);
    }

    if (lexer->eof(lexer)) {
        return valid[ALONE] ? ALONE : -1;
    }

    // `scoped_guard(a)` over `scoped_guard(b) {`
    if (!valid[WITH_BLOCK]) {
        return lexer->lookahead == '{' && valid[WITH_BODY] ? WITH_BODY : -1;
    }

    // `module_init(a)` over `module_exit(b)`
    return lines > 0 && (is_end(lexer) || starts_word(lexer->lookahead)) ? ALONE : -1;
}

// `b(c);` or `b(c) {` below a `FOO(a *)`, at the `(`
static bool goes_on_as_function(TSLexer *lexer) {
    if (lexer->lookahead == '(' && !skip_brackets(lexer)) {
        return false;
    }

    skip_blanks(lexer);

    return is_one_of(lexer, ";{");
}

// `*a)(`, `*)(`, `*a[2])(`: what a pointer to a function has after the macro
static bool goes_before_pointer(TSLexer *lexer) {
    while (lexer->lookahead == '*') {
        next(lexer);
        skip_blanks(lexer);
    }

    while (starts_word(lexer->lookahead)) {
        read_word(lexer);
        skip_blanks(lexer);
    }

    while (lexer->lookahead == '[' && skip_brackets(lexer)) {
        skip_blanks(lexer);
    }

    if (lexer->lookahead != ')') {
        return false;
    }

    next(lexer);
    skip_blanks(lexer);

    return lexer->lookahead == '(';
}

// At a `{`: if it has values, and not statements, which have a `;`
static bool is_list(TSLexer *lexer) {
    int depth = 0;

    while (!lexer->eof(lexer) && lexer->lookahead != ';') {
        if (is_one_of(lexer, "\"'")) {
            skip_quoted(lexer);
            continue;
        }

        depth += lexer->lookahead == '{' ? 1 : lexer->lookahead == '}' ? -1 : 0;
        next(lexer);

        if (depth == 0) {
            return true;
        }
    }

    return false;
}

// `a(_STD move(b))`, and in a function, where `FOO a(b);` is a declaration, `_STD cout << a;` and `_STD get<0>(a) = b;`
static bool goes_as_scope(TSLexer *lexer, bool is_item, int follows) {
    // `A a{_STD b(c)}`
    if (is_item && lexer->lookahead == '}') {
        return follows == A_CALL || follows == SOMETHING;
    }

    if (follows == A_CALL) {
        return !is_item || is_one_of(lexer, ".-=<+>");
    }

    return follows == SOMETHING && is_one_of(lexer, is_item ? "<." : "<.+-|{");
}

// What a word at the start of an item is, or -1 if the grammar knows it
static int at_start(TSLexer *lexer, const bool *valid, const Word *macro, bool arguments, int lines, uint32_t column) {
    bool is_word = starts_word(lexer->lookahead);
    // And not a field, nor after a `static`
    bool is_item = valid[WITH_BODY] || valid[WITH_BLOCK];
    // `Foo(int a);` in a class or after a `template <a>`, but `FOO_BAR(a);` isn't
    bool is_constructor = IS_CPP && !is_item && !(macro->capitals && (strchr(macro->text, '_') || !valid[ALONE]));
    int alone = valid[ALONE] ? ALONE : arguments && valid[AS_DECLARATION] ? AS_DECLARATION : -1;
    bool is_below = lines > 0 && valid[WITH_BODY] && lexer->get_column(lexer) > column;

    // `FOO { a(); }`, but in `int a{B{1}};` it is a value
    if (lexer->lookahead == '{' && (arguments || macro->capitals) && valid[WITH_BODY]) {
        return valid[IN_LIST] && is_list(lexer) ? -1 : WITH_BODY;
    }

    if (lexer->lookahead == '{' && arguments && macro->capitals) {
        return WITH_BLOCK;
    }

    if (valid[AS_DECLARATION] && arguments && lexer->lookahead == ';') {
        return is_item || is_constructor ? -1 : AS_DECLARATION;
    }

    if (valid[AS_DECLARATION] && arguments && lexer->lookahead == '=') {
        next(lexer);

        if (lexer->lookahead == '=') {
            return -1;
        }

        skip_blanks(lexer);

        return lexer->lookahead == '{' || !(is_item || is_constructor) ? AS_DECLARATION : -1;
    }

    // `FOO @interface a`, and `FOO(1)` over it
    if (lexer->lookahead == '@' && !valid[WITH_BODY]) {
        next(lexer);

        Word word = read_word(lexer);
        bool starts_class = is_in(STARTS_CLASS, &word) && (arguments || lines == 0);

        return starts_class ? BEFORE_TYPE : alone;
    }

    // `FOO` over `- (void)a;`
    if (is_one_of(lexer, "+-") && lines > 0 && !valid[WITH_BODY]) {
        return starts_method(lexer) ? alone : -1;
    }

    // `{ a(); FOO }`, and `struct { foo }`
    bool is_last = lexer->lookahead == '}' && (is_item ? macro->capitals && valid[WITH_BODY] : valid[ALONE]);

    if (is_last) {
        return alone;
    }

    if ((is_end(lexer) && lines > 0) || (lexer->eof(lexer) && !valid[ALONE])) {
        return is_like_macro(macro) || (arguments && is_item) ? alone : -1;
    }

    // `FOO(1)` over `[[a]] int b()`, and over `[a b]` in a function
    if (macro->capitals && lexer->lookahead == '[' && lines > 0) {
        return valid[WITH_BODY] ? alone : BEFORE_TYPE;
    }

    // `FOO ~a()`
    if (macro->capitals && lexer->lookahead == '~') {
        return BEFORE_TYPE;
    }

    // `for_each(a)` over `(void)b();` and over `*b = 1;`
    if (!is_word) {
        return arguments && is_below && is_one_of(lexer, "(*") ? WITH_BODY : -1;
    }

    int follows = read_what_follows(lexer, macro);

    bool is_value = !is_item && (valid[IN_EXPRESSION] || valid[IN_PARAMETERS]);

    if (valid[AS_SCOPE] && (is_value || valid[WITH_BODY]) && macro->capitals && !arguments && lines == 0 &&
        goes_as_scope(lexer, is_item, follows)) {
        return AS_SCOPE;
    }

    // `FOO BAR` over `@interface a`
    if (follows == A_MACRO && lexer->lookahead == '@') {
        return alone;
    }

    if (follows == A_DECLARATION) {
        // `foo` over `int a;` in a function is a line that isn't finished
        if (lines > 0 && valid[WITH_BODY] && !arguments && !is_like_macro(macro)) {
            return -1;
        }

        // `module_init(a)` with an empty line below
        if (lines > 0 && (macro->capitals || (arguments && lines > 1 && !is_like_macro(macro)))) {
            // `FOO(1)` over `int a()`, below a `template <typename A>`
            return alone >= 0 && !(IS_CPP && alone == AS_DECLARATION) ? alone : BEFORE_TYPE;
        }

        return BEFORE_TYPE;
    }

    // `TEST(a) FOO {`
    if (arguments && macro->capitals && valid[WITH_BLOCK] && follows == SOMETHING && lexer->lookahead == '{') {
        return WITH_BLOCK;
    }

    // `FOO(a) __b(1);`
    if (arguments && follows == AN_ATTRIBUTE && valid[AS_DECLARATION] && lines == 0) {
        return AS_DECLARATION;
    }

    // `PyAPI_FUNC(a) b(c);` out of a function
    if (arguments && !macro->capitals && valid[AS_TYPE] && !valid[WITH_BODY] && follows == A_CALL &&
        (lines == 0 || macro->has_capital)) {
        return lines > 0 ? over_a_call(lexer, valid, true) : goes_on_as_function(lexer) ? AS_TYPE : -1;
    }

    // `FOO(a *) b(c);` out of a function
    if (arguments && macro->capitals && valid[AS_TYPE] && !valid[WITH_BODY] && follows == A_CALL) {
        return lines == 0 ? AS_TYPE : over_a_call(lexer, valid, true);
    }

    if (arguments && is_below) {
        return WITH_BODY;
    }

    // `FOO(a) b;`
    if (arguments && valid[AS_TYPE] && !valid[IN_EXPRESSION] && follows == SOMETHING &&
        (is_one_of(lexer, valid[WITH_BODY] ? ";,[" : valid[AS_PARAMETER] ? ";,[=)>" : ";,[=)") || (lexer->eof(lexer) && !valid[ALONE])) &&
        (macro->capitals || !valid[WITH_BODY])) {
        return AS_TYPE;
    }

    if (follows == AN_ELSE) {
        return macro->capitals || arguments ? ALONE : -1;
    }

    if (macro->capitals && (follows == AN_ITEM || (follows == A_MACRO && (arguments || lines > 0)))) {
        return alone;
    }

    if (arguments && lines == 0 && valid[WITH_BODY]) {
        return WITH_BODY;
    }

    if (!macro->capitals) {
        return arguments && follows == A_CALL ? over_a_call(lexer, valid, false) : -1;
    }

    // Out of a function `FOO(a)` can be the type of what is below
    return lines > 0 && (valid[WITH_BODY] || (arguments && follows != A_CALL)) ? alone : -1;
}

// `{ FOO(a) FOO(b) 1 }`, `{ FOO BAR }`, but in `enum { A FOO }` it's the second one that is a macro
static bool goes_in_list(TSLexer *lexer, bool arguments, int lines, bool is_enum) {
    if (arguments) {
        return starts_word(lexer->lookahead) || is_one_of(lexer, "{}\"#");
    }

    // `FOO` over `#undef BAR` and `a`
    while (lexer->lookahead == '#') {
        skip_line(lexer);
        lines = 1 + skip_blanks(lexer);
    }

    if (!starts_word(lexer->lookahead) || (is_enum && lines == 0)) {
        return false;
    }

    Word after = read_word(lexer);

    skip_blanks(lexer);

    // `A` over `FOO(1) = 2`
    if (is_enum && lexer->lookahead == '(' && skip_brackets(lexer)) {
        skip_blanks(lexer);
        return !is_one_of(lexer, "=,}");
    }

    return !is_keyword(&after);
}

// `NS_ENUM(int, a) {`, `SD_OPTIONS(int) {`
static bool is_like_enum(const Word *word) {
    unsigned length = word->length;

    return (length > 5 && strcmp(word->text + length - 5, "_ENUM") == 0) ||
           (length > 8 && strcmp(word->text + length - 8, "_OPTIONS") == 0);
}

// `(id)__unused a`, but in `(id)URL options:(id)a` it's the name
static bool goes_before_parameter(TSLexer *lexer) {
    if (!starts_word(lexer->lookahead)) {
        return false;
    }

    Word name = read_word(lexer);

    skip_blanks(lexer);

    return !is_like_macro(&name) && lexer->lookahead != ':';
}

static bool scan_macro(TSLexer *lexer, const bool *valid) {
    uint32_t column = valid[WITH_BODY] || valid[AFTER_NAME] ? lexer->get_column(lexer) : 0;
    // `FOO(a)` in the first column, below a `static FOO(b)`
    bool is_new = valid[AFTER_NAME] && valid[ALONE] && column == 0;
    Word macro = read_word(lexer);

    if (is_keyword(&macro)) {
        return false;
    }

    lexer->mark_end(lexer);

    // `if FOO (a)`
    if (valid[IN_IF]) {
        lexer->result_symbol = IN_IF;
        return true;
    }

    int lines = skip_blanks(lexer);

    // `FOO ## a`, `FOO #a`
    if (lines == 0 && lexer->lookahead == '#') {
        return false;
    }

    // `FOO_PRIVATE:` over the members of a class, but `a : 3;`
    if (valid[AS_ACCESS] && lines == 0 && lexer->lookahead == ':') {
        next(lexer);

        lexer->result_symbol = AS_ACCESS;
        return is_like_macro(&macro) && (skip_blanks(lexer) > 0 || lexer->eof(lexer));
    }

    // The first letter of what it has
    int32_t first = 0;
    bool arguments = lines == 0 && lexer->lookahead == '(';

    if (arguments) {
        first = skip_brackets(lexer);

        if (!first) {
            return false;
        }

        lines = skip_blanks(lexer);

        // `int FOO (*a)(int b)`
        if (first == '*' && valid[BEFORE_NAME] && is_like_macro(&macro) && is_one_of(lexer, "([")) {
            lexer->result_symbol = BEFORE_POINTER;
            return true;
        }

        // `int FOO(1) (*a)(int b)`, but in `int FOO(a)(int b)` it's the name
        if (valid[BEFORE_NAME] && is_like_macro(&macro) && lexer->lookahead == '(') {
            next(lexer);
            lexer->result_symbol = BEFORE_NAME;
            return lexer->lookahead == '*';
        }
    }

    // `T` is more of a type, and `X(1)` a macro
    macro.capitals = macro.capitals && (macro.length > 1 || arguments);

    if (lines < 0) {
        return false;
    }

    // `return _STD move(a);`
    if (valid[AS_SCOPE] && !valid[BEFORE_TYPE] && !arguments && lines == 0 && macro.capitals && starts_word(lexer->lookahead)) {
        Word name = read_word(lexer);

        lexer->result_symbol = AS_SCOPE;
        return !is_keyword(&name);
    }

    // `void (FOO *a)(int b)`
    if (valid[BEFORE_POINTER] && !valid[BEFORE_NAME] && !arguments && lexer->lookahead == '*') {
        lexer->result_symbol = BEFORE_POINTER;
        return is_like_macro(&macro) && goes_before_pointer(lexer);
    }

    bool is_typeof = is_in(TYPEOF, &macro) || (valid[IN_METHOD_TYPE] && macro.capitals && lexer->lookahead == ')');

    if (valid[AS_TYPE] && arguments && is_typeof) {
        lexer->result_symbol = AS_TYPE;
        return true;
    }

    if (valid[AS_TYPE] && arguments && first != ')' && is_one_of(lexer, "*&") && !(lines > 0 && valid[WITH_BODY])) {
        lexer->result_symbol = AS_TYPE;
        return goes_as_type(lexer, valid, &macro);
    }

    // `using a = FOO(&b);`
    if (valid[AS_TYPE] && first == '&' && lexer->lookahead == ';' && !valid[IN_EXPRESSION] && !valid[ALONE]) {
        lexer->result_symbol = AS_TYPE;
        return true;
    }

    if (valid[AS_ENUM] && arguments && lexer->lookahead == '{' && is_like_enum(&macro)) {
        lexer->result_symbol = AS_ENUM;
        return true;
    }

    // `- (void)a FOO;`, but `URL:` is more of the name
    if (valid[AFTER_METHOD]) {
        lexer->result_symbol = AFTER_METHOD;
        return is_like_macro(&macro) && lexer->lookahead != ':';
    }

    // `- (id) FOO a;`
    if (valid[BEFORE_METHOD]) {
        lexer->result_symbol = BEFORE_METHOD;

        Word name = read_word(lexer);

        return is_like_macro(&macro) && name.length > 0 && !is_like_macro(&name);
    }

    // `a() : FOO(1) b(2) {`
    if (valid[BEFORE_INITIALIZER]) {
        lexer->result_symbol = BEFORE_INITIALIZER;
        return is_like_macro(&macro) && starts_word(lexer->lookahead);
    }

    if (valid[BEFORE_PARAMETER]) {
        lexer->result_symbol = BEFORE_PARAMETER;
        return is_like_macro(&macro) && goes_before_parameter(lexer);
    }

    if (valid[AFTER_BODY]) {
        lexer->result_symbol = AFTER_BODY;
        return is_like_macro(&macro) && goes_after_body(lexer, &macro, arguments);
    }

    // Where `a` can be a type too, `a b` is a declaration
    bool is_name = valid[BEFORE_NAME] && !arguments && (is_one_of(lexer, ",=") || !is_like_macro(&macro));

    if (valid[AFTER_NAME] && !(is_new && arguments) && !is_name) {
        lexer->result_symbol = AFTER_NAME;
        return goes_after_name(lexer, &macro, arguments);
    }

    if (valid[BEFORE_TAG]) {
        bool is_before = goes_before_tag(lexer, &macro, arguments);

        // `struct FOO(a, b) c;`, but `struct a (*b)(int c);`
        lexer->result_symbol = is_before ? BEFORE_TAG : AS_TYPE;
        return is_before || (arguments && first != '*' && first != '&' && valid[AS_TYPE]);
    }

    if (valid[BEFORE_NAME] && !valid[BEFORE_TYPE]) {
        lexer->result_symbol = BEFORE_NAME;
        return goes_before_name(lexer, valid, &macro, first, lines);
    }

    if (valid[IN_TYPE] && !valid[IN_EXPRESSION]) {
        if (!starts_word(lexer->lookahead)) {
            return false;
        }

        int follows = read_what_follows(lexer, &macro);

        // `(_STD a)`, which is a type or a value
        if (valid[AS_SCOPE] && macro.capitals && !arguments && follows == SOMETHING && lexer->lookahead == ')') {
            lexer->result_symbol = AS_SCOPE;
            return true;
        }

        // `(FOO(a) _Nullable)`, but `a<B(c) const &>` has a function
        bool is_type = valid[AS_TYPE] && arguments && follows == NOTHING && !(IS_CPP && is_one_of(lexer, "&,;>"));

        lexer->result_symbol = is_type ? AS_TYPE : BEFORE_TYPE;
        return is_type || goes_in_type(lexer, follows);
    }

    // `template <FOO(a)... b>`
    if (valid[AS_PARAMETER] && macro.capitals && arguments && lexer->lookahead == '.') {
        lexer->result_symbol = AS_TYPE;
        return true;
    }

    if (valid[AS_PARAMETER] && macro.capitals && arguments && is_one_of(lexer, ",>=")) {
        lexer->result_symbol = AS_PARAMETER;
        return true;
    }

    // `{_STD a<b>(c)}`
    if (valid[IN_LIST] && !valid[WITH_BODY] && valid[AS_SCOPE] && macro.capitals && !arguments && lines == 0 &&
        starts_word(lexer->lookahead)) {
        Word name = read_word(lexer);

        lexer->result_symbol = is_like_macro(&name) ? IN_LIST : AS_SCOPE;
        return !is_keyword(&name);
    }

    if (valid[IN_LIST] && !valid[WITH_BODY]) {
        lexer->result_symbol = IN_LIST;
        // Only in an enum there can be a loose `#endif`
        return macro.capitals && goes_in_list(lexer, arguments, lines, valid[ENDIF]);
    }

    int is = at_start(lexer, valid, &macro, arguments, lines, column);

    lexer->result_symbol = is;

    return is >= 0 && valid[is];
}

static bool wants_macro(const bool *valid) {
    for (int i = AFTER_BODY; i <= WITH_BODY; i++) {
        if (valid[i] && i != IN_EXPRESSION && i != IN_METHOD_TYPE && i != IN_PARAMETERS) {
            return true;
        }
    }

    return false;
}

// Where `[[a b] c]` is a message, `[[a]]`, `[[a, b]]`, `[[a(b)]]` and `[[a::b]]` are attributes
static bool scan_attribute_start(TSLexer *lexer) {
    next(lexer);

    if (lexer->lookahead != '[') {
        return false;
    }

    next(lexer);
    lexer->mark_end(lexer);
    lexer->result_symbol = ATTRIBUTE_START;

    skip_blanks(lexer);

    if (!starts_word(lexer->lookahead)) {
        return false;
    }

    read_word(lexer);
    skip_blanks(lexer);

    return is_one_of(lexer, "](,:");
}

// `#a`, in what a macro stands for
static bool scan_string_of(TSLexer *lexer) {
    next(lexer);

    while (is_one_of(lexer, " \t")) {
        next(lexer);
    }

    Word word = read_word(lexer);

    lexer->mark_end(lexer);
    lexer->result_symbol = STRING_OF;

    return word.length > 0;
}

static bool scan_line_end(TSLexer *lexer) {
    // A `\` with nothing below doesn't go on
    while (is_one_of(lexer, " \t\r\\")) {
        bool goes_on = lexer->lookahead == '\\';

        lexer->advance(lexer, true);

        if (goes_on && is_one_of(lexer, "\r\n")) {
            lexer->advance(lexer, true);
        }
    }

    if (lexer->lookahead != '\n' && !lexer->eof(lexer)) {
        return false;
    }

    next(lexer);
    lexer->mark_end(lexer);
    lexer->result_symbol = LINE_END;

    return true;
}

// The `<` of `a<b>`, when it can't be a comparison. With the two of them the parser would go on in both ways, and
// what has many templates in others is more ways than it keeps.
static bool scan_template_start(TSLexer *lexer, bool after_blank) {
    next(lexer);

    if (is_one_of(lexer, "<=")) {
        return false;
    }

    lexer->mark_end(lexer);
    lexer->result_symbol = TEMPLATE_START;

    Angles angles = skip_angles(lexer);

    if (!angles.closes || !angles.can_be_two) {
        return angles.closes;
    }

    // `a<b, c>(d)` and `a<b, c> d`, but not `a < b, c > d`
    bool is_tight = !after_blank && !starts_word(lexer->lookahead) && !is_digit(lexer->lookahead);

    skip_blanks(lexer);

    // `a < b, c >> d`
    if (lexer->lookahead == '>') {
        next(lexer);
        skip_blanks(lexer);
    }

    return is_tight ||
           !(starts_word(lexer->lookahead) || is_digit(lexer->lookahead) || is_one_of(lexer, "\"'!&(*+-[~"));
}

static bool scan_c(Conditionals *conditionals, TSLexer *lexer, const bool *valid) {
    if (valid[LINE_END] && !valid[RECOVERING]) {
        return scan_line_end(lexer);
    }

    if (valid[AFTER_ARGUMENTS] && !valid[RECOVERING]) {
        lexer->result_symbol = AFTER_ARGUMENTS;
        return true;
    }

    if (valid[SKIPPED_GROUP] && !valid[RECOVERING]) {
        lexer->mark_end(lexer);
        lexer->result_symbol = SKIPPED_GROUP;
        skip_branches(lexer, true);

        return true;
    }

    bool starts_line = false;
    uint32_t blanks = 0;

    while (is_one_of(lexer, " \t\r\n\f\v\\")) {
        // `\` and a line end: what is below goes on with the line
        bool goes_on = lexer->lookahead == '\\';

        starts_line = starts_line || lexer->lookahead == '\n';
        blanks++;
        lexer->advance(lexer, true);

        if (goes_on && lexer->lookahead == '\r') {
            lexer->advance(lexer, true);
        }

        if (goes_on && lexer->lookahead != '\n') {
            return false;
        }

        if (goes_on) {
            lexer->advance(lexer, true);
        }
    }

    // In `"#"` it isn't a directive
    if (lexer->lookahead == '#') {
        bool is_first = starts_line || lexer->get_column(lexer) == blanks ||
                        (conditionals->depth > 0 && conditionals->open[conditionals->depth - 1] == REST_STARTS);

        if (is_first) {
            return scan_directive(conditionals, lexer, valid);
        }

        return valid[STRING_OF] && !valid[RECOVERING] && scan_string_of(lexer);
    }

    if (valid[ATTRIBUTE_START] && !valid[RECOVERING] && lexer->lookahead == '[') {
        return scan_attribute_start(lexer);
    }

    if (valid[TEMPLATE_START] && !valid[RECOVERING] && lexer->lookahead == '<') {
        return scan_template_start(lexer, blanks > 0);
    }

    return wants_macro(valid) && !valid[RECOVERING] && starts_word(lexer->lookahead) && scan_macro(lexer, valid);
}

static unsigned write_conditionals(const Conditionals *conditionals, char *buffer) {
    memcpy(buffer, conditionals, 1 + conditionals->depth);
    return 1 + conditionals->depth;
}

static unsigned read_conditionals(Conditionals *conditionals, const char *buffer, unsigned length) {
    conditionals->depth = 0;

    if (length == 0) {
        return 0;
    }

    memcpy(conditionals, buffer, 1 + (unsigned)(uint8_t)buffer[0]);

    return 1 + conditionals->depth;
}

// What tree-sitter calls, for a language that scans with `scan`
#define C_SCANNER_WITH(language, scan)                                                                          \
    void *tree_sitter_##language##_external_scanner_create(void) { return ts_calloc(1, sizeof(Conditionals)); } \
                                                                                                                \
    void tree_sitter_##language##_external_scanner_destroy(void *payload) { ts_free(payload); }                 \
                                                                                                                \
    unsigned tree_sitter_##language##_external_scanner_serialize(void *payload, char *buffer) {                 \
        return write_conditionals(payload, buffer);                                                             \
    }                                                                                                           \
                                                                                                                \
    void tree_sitter_##language##_external_scanner_deserialize(void *payload, const char *buffer, unsigned n) { \
        read_conditionals(payload, buffer, n);                                                                  \
    }                                                                                                           \
                                                                                                                \
    bool tree_sitter_##language##_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {     \
        return scan(payload, lexer, valid);                                                                     \
    }

#define C_SCANNER(language) C_SCANNER_WITH(language, scan_c)
