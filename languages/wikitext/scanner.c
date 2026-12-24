#include "tree_sitter/alloc.h"
#include "tree_sitter/parser.h"

#include <stddef.h>
#include <string.h>
#include <wctype.h>

// What is open in a wiki, and where each thing ends. As in MediaWiki, what never closes is text, so
// before something opens its end is looked for, no further than the end of what it is in.

enum {
    COMMENT,
    AFTER_COMMENT,
    NEWLINE,
    PLAIN,
    LITERAL,
    HEADING1,
    HEADING2,
    HEADING3,
    HEADING4,
    HEADING5,
    HEADING6,
    HEADING_END,
    REDIRECT,
    UNORDERED,
    ORDERED,
    DEFINITION,
    RULE,
    PREFORMATTED,
    TABLE_START,
    TABLE_END,
    TABLE_CUT,
    CAPTION,
    ROW,
    CELL,
    HEADER,
    WITH_ATTRIBUTES,
    WITHOUT_ATTRIBUTES,
    TEMPLATE,
    TEMPLATE_END,
    PARAMETER,
    PARAMETER_END,
    NAME,
    FUNCTION_NAME,
    PIPE,
    NAMED,
    POSITIONAL,
    LINK,
    FILE_LINK,
    LINK_END,
    LINK_TARGET,
    FILE_OPTION,
    FILE_CAPTION,
    EXTERNAL,
    EXTERNAL_END,
    URL,
    BOLD,
    BOLD_END,
    ITALIC,
    ITALIC_END,
    ELEMENT,
    RAW,
    GALLERY,
    VOID,
    LONE,
    ELEMENT_END,
    LONE_END,
    RAW_TEXT,
    ENTITY,
    SIGNATURE,
    BEHAVIOR_SWITCH,
};

// A frame is something open. `IN_TEXT` is a link or a parameter after its first `|`, and `IN_FUNCTION`
// a function whose arguments have no names.
typedef enum {
    IN_NOTHING,
    IN_BOLD,
    IN_ITALIC,
    IN_TEMPLATE,
    IN_FUNCTION,
    IN_PARAMETER,
    IN_PARAMETER_TEXT,
    IN_LINK,
    IN_LINK_TEXT,
    IN_FILE,
    IN_EXTERNAL,
    IN_TABLE,
    IN_OPEN_TABLE,
    IN_ELEMENT,
    IN_RAW,
    IN_GALLERY,
} Kind;

typedef struct {
    uint8_t kind;
    uint16_t name;
} Frame;

#define MAX_DEPTH 200
#define MAX_NAME 24

// `in_cells` is a line that starts with `|` or `!`: only there `||` is another cell.
typedef struct {
    uint8_t depth;
    uint8_t heading;
    uint8_t term_depth;
    bool in_term;
    bool in_cells;
    bool in_header;
    bool is_start;
    bool at_line_start;
    bool after_colon;
    bool is_comment_line;
    Frame frames[MAX_DEPTH];
} Scanner;

static const char *const HTML[] = {
    "abbr", "b", "bdi", "bdo", "big", "blockquote", "br", "caption", "center", "cite", "code", "data",
    "dd", "del", "dfn", "div", "dl", "dt", "em", "font", "h1", "h2", "h3", "h4", "h5", "h6", "hr", "i",
    "includeonly", "ins", "kbd", "li", "link", "mark", "meta", "noinclude", "ol", "onlyinclude", "p",
    "q", "rb", "rp", "rt", "rtc", "ruby", "s", "samp", "small", "span", "strike", "strong", "sub",
    "sup", "table", "td", "th", "time", "tr", "translate", "tt", "tvar", "u", "ul", "var", "wbr", 0,
};

static const char *const VOIDS[] = {"br", "hr", "link", "meta", "wbr", 0};

static const char *const RAWS[] = {
    "categorytree", "ce", "charinsert", "chem", "graph", "hiero", "inputbox", "mapframe", "maplink",
    "math", "nowiki", "pre", "score", "source", "syntaxhighlight", "templatedata", "timeline", 0,
};

static const char *const EXTENSIONS[] = {
    "gallery", "indicator", "poem", "ref", "references", "section", "templatestyles", 0,
};

static const char *const PROTOCOLS[] = {
    "ftp", "ftps", "git", "gopher", "http", "https", "irc", "ircs", "nntp", "redis", "sftp", "ssh",
    "svn", "telnet", "worldwind", 0,
};

static const char *const FUNCTIONS[] = {
    "anchorencode", "basepagename", "bidi", "canonicalurl", "defaultcategorysort", "defaultsort",
    "defaultsortkey", "displaytitle", "filepath", "formatnum", "fullpagename", "fullurl", "gender",
    "grammar", "int", "lc", "lcfirst", "localurl", "msg", "msgnw", "namespace", "ns", "nse",
    "numberofarticles", "numberofpages", "numberofusers", "numberingroup", "padleft", "padright",
    "pagename", "pagesincat", "pagesincategory", "pagesinnamespace", "pagesinns", "pagesize", "plural",
    "protectionexpiry", "protectionlevel", "raw", "revisionday", "revisionid", "revisionuser",
    "rootpagename", "safesubst", "subjectpagename", "subpagename", "subst", "talkpagename", "uc",
    "ucfirst", "urlencode", 0,
};

static const char *const POSITIONAL_FUNCTIONS[] = {
    "#dateformat", "#explode", "#expr", "#formatdate", "#if", "#iferror", "#ifeq", "#ifexist",
    "#ifexpr", "#len", "#pos", "#rel2abs", "#replace", "#rpos", "#sub", "#time", "#timel",
    "#titleparts", "#urldecode", 0,
};

static const char *const FILES[] = {
    "djvu", "flac", "gif", "jpeg", "jpg", "mid", "mp3", "mp4", "mpeg", "mpg", "oga", "ogg", "ogv",
    "opus", "pdf", "png", "stl", "svg", "tif", "tiff", "wav", "webm", "webp", "xcf", 0,
};

static const char *const OPTIONS[] = {
    "baseline", "border", "bottom", "center", "centre", "frame", "framed", "frameless", "left",
    "middle", "none", "right", "sub", "super", "text-bottom", "text-top", "thumb", "thumbnail", "top",
    "upright", 0,
};

static const char *const VALUED_OPTIONS[] = {
    "alt", "class", "end", "lang", "link", "page", "start", "thumb", "thumbtime", "upright", 0,
};

static bool is_one_of(const char *const *words, const char *word) {
    for (; *words; words++) {
        if (strcmp(*words, word) == 0) return true;
    }

    return false;
}

static bool is_transparent(const char *name) { return is_one_of(HTML, name); }

static bool is_known(const char *name) {
    return is_transparent(name) || is_one_of(RAWS, name) || is_one_of(EXTENSIONS, name);
}

static uint16_t hash(const char *name) {
    uint16_t hash = 0;
    for (; *name; name++) hash = (uint16_t)(hash * 31 + (unsigned char)*name);

    return hash;
}

static void advance(TSLexer *lexer) { lexer->advance(lexer, false); }

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r'; }

static void pass_blanks(TSLexer *lexer) {
    while (is_blank(lexer->lookahead)) advance(lexer);
}

static unsigned pass_run(TSLexer *lexer, int32_t c) {
    unsigned length = 0;
    for (; lexer->lookahead == c; length++) advance(lexer);

    return length;
}

static bool pass(TSLexer *lexer, const char *word) {
    for (; *word; word++) {
        if (lexer->lookahead != *word) return false;
        advance(lexer);
    }

    return true;
}

static bool is_of_word(int32_t c) { return iswalnum(c) || c == '-' || c == '_'; }

// In lower case, and cut when it is longer than anything known
static void read_word(TSLexer *lexer, char *word) {
    unsigned length = 0;

    for (; is_of_word(lexer->lookahead); advance(lexer)) {
        int32_t c = lexer->lookahead;
        if (length < MAX_NAME - 1) word[length++] = c < 128 ? (char)towlower(c) : '?';
    }

    word[length] = 0;
}

// Up to what is after `-->`
static void pass_comment(TSLexer *lexer) {
    while (!lexer->eof(lexer)) {
        if (lexer->lookahead != '-') {
            advance(lexer);
            continue;
        }

        if (pass_run(lexer, '-') >= 2 && lexer->lookahead == '>') {
            advance(lexer);
            return;
        }
    }
}

// Up to a `</name`, and whether there is one
static bool pass_raw(TSLexer *lexer, uint16_t name) {
    char word[MAX_NAME];

    while (!lexer->eof(lexer)) {
        if (!pass(lexer, "</")) {
            if (lexer->lookahead != '<') advance(lexer);
            continue;
        }

        read_word(lexer, word);
        if (hash(word) == name) return true;
    }

    return false;
}

static bool is_format(Kind kind) { return kind == IN_BOLD || kind == IN_ITALIC; }

static bool is_table(Kind kind) { return kind == IN_TABLE || kind == IN_OPEN_TABLE; }

static bool is_link(Kind kind) { return kind == IN_LINK || kind == IN_LINK_TEXT || kind == IN_FILE; }

static bool is_braces(Kind kind) { return kind >= IN_TEMPLATE && kind <= IN_PARAMETER_TEXT; }

static bool splits(Kind kind) {
    return kind == IN_TEMPLATE || kind == IN_FUNCTION || kind == IN_PARAMETER || kind == IN_LINK ||
           kind == IN_FILE;
}

// How many frames there are without the bold and the italic of the line
static unsigned depth_of_line(const Scanner *scanner) {
    unsigned depth = scanner->depth;
    while (depth > 0 && is_format(scanner->frames[depth - 1].kind)) depth--;

    return depth;
}

static Kind kind_of_line(const Scanner *scanner) {
    unsigned depth = depth_of_line(scanner);

    return depth > 0 ? scanner->frames[depth - 1].kind : IN_NOTHING;
}

static bool is_in_braces(const Scanner *scanner) {
    for (unsigned i = 0; i < scanner->depth; i++) {
        if (is_braces(scanner->frames[i].kind)) return true;
    }

    return false;
}

static bool is_in_link(const Scanner *scanner) {
    for (unsigned i = 0; i < scanner->depth; i++) {
        if (is_link(scanner->frames[i].kind)) return true;
    }

    return false;
}

static void open(Scanner *scanner, Kind kind, uint16_t name) {
    if (scanner->depth < MAX_DEPTH) scanner->frames[scanner->depth++] = (Frame){kind, name};
}

static void close(Scanner *scanner) { scanner->depth = depth_of_line(scanner) - 1; }

static bool found(TSLexer *lexer, unsigned symbol) {
    lexer->result_symbol = symbol;
    return true;
}

static bool found_here(TSLexer *lexer, unsigned symbol) {
    lexer->mark_end(lexer);
    return found(lexer, symbol);
}

#define MAX_BRACES 64

// The name of a template takes no more than a line: `|` or `:` is after it
typedef enum { BEFORE_NAME, IN_NAME, AFTER_NAME, PAST_NAME } NamePlace;

// What a search goes through. `braces` are the runs of `{` that are open, and `opened` how many elements
// with the name of each frame.
typedef struct {
    Kind goal;
    uint16_t name;
    bool is_transparent;
    NamePlace name_place;
    unsigned links;
    unsigned tables;
    unsigned elements;
    unsigned open_braces;
    unsigned braces[MAX_BRACES];
    uint8_t opened[MAX_DEPTH];
} Search;

static bool is_at_top(const Search *search) {
    return search->open_braces == 0 && search->links == 0 && search->tables == 0;
}

// https://www.mediawiki.org/wiki/Preprocessor_ABNF#Ideal_precedence
// `}` close the last `{` open, three by three while they can, and then two by two. Says how many braces
// close the first one, if they do.
static unsigned close_braces(Search *search, unsigned length) {
    while (length >= 2 && search->open_braces > 0) {
        unsigned *last = &search->braces[search->open_braces - 1];
        unsigned closed = length > 2 && *last > 2 ? 3 : 2;

        length -= closed;
        *last -= closed;

        if (*last >= 2) continue;

        search->open_braces--;
        if (search->goal == IN_TEMPLATE && search->open_braces == 0) return *last == 0 ? closed : 1;
    }

    return 0;
}

// Whether `c` can be there
static bool passes_name(Search *search, int32_t c) {
    bool is_in_first = search->goal == IN_TEMPLATE && search->open_braces == 1;
    if (!is_in_first || search->name_place == PAST_NAME || is_blank(c) || c == '}') return true;

    if (c == '\n') {
        if (search->name_place == IN_NAME) search->name_place = AFTER_NAME;
        return true;
    }

    if (c == '|' || c == ':') {
        search->name_place = PAST_NAME;
        return true;
    }

    if (search->name_place == AFTER_NAME) return false;
    search->name_place = IN_NAME;

    return true;
}

// The end of an element that is around ends the search too
static bool leaves(const Scanner *scanner, Search *search, uint16_t name) {
    for (unsigned i = scanner->depth; i > 0; i--) {
        if (scanner->frames[i - 1].kind != IN_ELEMENT || scanner->frames[i - 1].name != name) continue;
        if (search->opened[i - 1] == 0) return true;
        search->opened[i - 1]--;
        return false;
    }

    return false;
}

static void count_element(const Scanner *scanner, Search *search, uint16_t name) {
    if (search->goal == IN_ELEMENT && search->name == name) {
        search->elements++;
        return;
    }

    for (unsigned i = scanner->depth; i > 0; i--) {
        if (scanner->frames[i - 1].kind == IN_ELEMENT && scanner->frames[i - 1].name == name) {
            search->opened[i - 1]++;
            return;
        }
    }
}

// Whether the goal of a search is ahead, before the end of what is around. For braces, how many of them
// open.
static unsigned find(const Scanner *scanner, TSLexer *lexer, Search *search) {
    Kind around = kind_of_line(scanner);
    Kind goal = search->goal;
    bool is_bound = goal == IN_EXTERNAL || goal == IN_ELEMENT || goal == IN_LINK;
    bool is_cut = goal == IN_EXTERNAL || (goal == IN_ELEMENT && search->is_transparent);
    bool in_braces = is_in_braces(scanner);
    bool in_link = is_in_link(scanner);
    bool at_line_start = false;
    int32_t previous = 0;
    char word[MAX_NAME] = "";

    while (!lexer->eof(lexer)) {
        int32_t c = lexer->lookahead;
        bool was_line_start = at_line_start;
        at_line_start = c == '\n' || (at_line_start && is_blank(c));

        if (c == '<') {
            advance(lexer);

            if (lexer->lookahead == '!') {
                advance(lexer);
                if (pass(lexer, "--")) pass_comment(lexer);
                at_line_start = was_line_start;
                continue;
            }
        }

        if (!passes_name(search, c)) return 0;

        if (c == '{') {
            unsigned length = pass_run(lexer, '{');

            if (length >= 2 && search->open_braces < MAX_BRACES) {
                search->braces[search->open_braces++] = length;
            }

            if (length == 1 && was_line_start && lexer->lookahead == '|') search->tables++;
            previous = c;
            continue;
        }

        if (c == '}') {
            unsigned length = pass_run(lexer, '}');
            if (length >= 2 && search->open_braces == 0 && in_braces) return 0;

            unsigned closed = close_braces(search, length);
            if (closed > 0) return closed;
            previous = c;
            continue;
        }

        if (c != '<') advance(lexer);

        if (c == '\n' && goal == IN_EXTERNAL && is_at_top(search)) return 0;

        if (c == '[' && lexer->lookahead == '[') {
            advance(lexer);
            search->links++;
        }

        if (c == ']' && search->open_braces == 0) {
            if (goal == IN_EXTERNAL && search->links == 0) return 1;

            if (lexer->lookahead == ']') {
                advance(lexer);
                if (search->links == 0 && in_link) return 0;
                if (search->links > 0) search->links--;
                if (goal == IN_LINK && search->links == 0) return 1;
            }
        }

        if (c == '|' && was_line_start && lexer->lookahead == '}' && search->open_braces == 0) {
            advance(lexer);
            if (lexer->lookahead == '}') return 0;
            if (search->tables == 0) return goal == IN_TABLE;
            search->tables--;
            continue;
        }

        if (c == '|' && is_at_top(search)) {
            if (is_cut && splits(around)) return 0;
            if (is_cut && is_table(around) && lexer->lookahead == '|') return 0;
            if (is_bound && is_table(around) && was_line_start) return 0;
        }

        if (c == '!' && was_line_start && is_cut && is_table(around) && is_at_top(search)) return 0;

        if (c == '<' && lexer->lookahead == '/') {
            advance(lexer);
            read_word(lexer, word);
            uint16_t name = hash(word);
            word[0] = 0;

            if (goal == IN_ELEMENT && search->name == name) {
                if (search->elements == 0) return !search->is_transparent || is_at_top(search);
                search->elements--;
                continue;
            }

            if (goal != IN_TEMPLATE && leaves(scanner, search, name)) return 0;
            continue;
        }

        if (c == '<') {
            read_word(lexer, word);
            previous = c;
            continue;
        }

        if (c == '>' && word[0]) {
            bool is_raw = is_one_of(RAWS, word) && previous != '/';
            if (is_raw && !pass_raw(lexer, hash(word))) return 0;
            if (!is_raw && previous != '/') count_element(scanner, search, hash(word));
            word[0] = 0;
        }

        previous = c;
    }

    return 0;
}

static bool scan_comment(Scanner *scanner, TSLexer *lexer) {
    pass_comment(lexer);
    scanner->is_comment_line = scanner->is_comment_line || scanner->at_line_start;

    return found_here(lexer, COMMENT);
}

// `<` and what is after it: nothing is marked yet
static bool scan_tag(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    char word[MAX_NAME];
    Kind around = kind_of_line(scanner);
    advance(lexer);

    if (lexer->lookahead == '!') {
        advance(lexer);
        if (pass(lexer, "--")) return scan_comment(scanner, lexer);
        return found(lexer, LITERAL);
    }

    bool is_end = lexer->lookahead == '/';
    if (is_end) advance(lexer);

    read_word(lexer, word);
    uint16_t name = hash(word);

    if (is_end) {
        unsigned depth = depth_of_line(scanner);
        bool is_last = depth > 0 && scanner->frames[depth - 1].name == name && around >= IN_ELEMENT;

        if (valid[ELEMENT_END] && is_last) {
            close(scanner);
            return found(lexer, ELEMENT_END);
        }

        if (valid[TABLE_CUT] && is_table(around) && depth > 1 && scanner->frames[depth - 2].name == name) {
            close(scanner);
            return found(lexer, TABLE_CUT);
        }

        if (valid[LONE_END] && is_known(word)) return found(lexer, LONE_END);
        return found(lexer, LITERAL);
    }

    if (!iswalpha(word[0])) return found(lexer, LITERAL);

    unsigned braces = 0;
    int32_t previous = 0;

    while (lexer->lookahead != '>' || braces > 0) {
        int32_t c = lexer->lookahead;
        if (lexer->eof(lexer) || (c == '<' && braces == 0)) return found(lexer, LITERAL);
        if (c == '{') braces++;
        if (c == '}' && braces > 0) braces--;
        previous = c;
        advance(lexer);
    }

    advance(lexer);

    if (previous == '/' || is_one_of(VOIDS, word)) return found(lexer, VOID);

    if (is_one_of(RAWS, word) || strcmp(word, "gallery") == 0) {
        if (!pass_raw(lexer, name)) return found(lexer, LONE);
        bool is_gallery = strcmp(word, "gallery") == 0;
        open(scanner, is_gallery ? IN_GALLERY : IN_RAW, name);
        return found(lexer, is_gallery ? GALLERY : RAW);
    }

    Search search = {.goal = IN_ELEMENT, .name = name, .is_transparent = is_transparent(word)};

    if (scanner->depth < MAX_DEPTH && find(scanner, lexer, &search)) {
        open(scanner, IN_ELEMENT, name);
        return found(lexer, ELEMENT);
    }

    return found(lexer, is_known(word) ? LONE : LITERAL);
}

static bool scan_braces(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    Kind around = kind_of_line(scanner);
    unsigned length = pass_run(lexer, '{');
    bool is_first = scanner->at_line_start || scanner->after_colon;

    if (length == 1 && lexer->lookahead == '|' && is_first && valid[TABLE_START] && !splits(around)) {
        advance(lexer);
        lexer->mark_end(lexer);

        Search search = {.goal = IN_TABLE};
        open(scanner, find(scanner, lexer, &search) ? IN_TABLE : IN_OPEN_TABLE, 0);
        return found(lexer, TABLE_START);
    }

    if (length >= 2 && valid[TEMPLATE] && scanner->depth < MAX_DEPTH) {
        Search search = {.goal = IN_TEMPLATE, .open_braces = 1, .braces = {length}};
        unsigned taken = find(scanner, lexer, &search);

        if (taken >= 2) {
            open(scanner, taken == 2 ? IN_TEMPLATE : IN_PARAMETER, 0);
            return found(lexer, taken == 2 ? TEMPLATE : PARAMETER);
        }
    }

    return found(lexer, LITERAL);
}

static bool is_target_end(int32_t c) {
    return c == '|' || c == ']' || c == '[' || c == '{' || c == '}' || c == '<' || c == '>' || c == '\n';
}

// `[[File:a.png` and `[[Archivo:a.png`
static bool scan_link(Scanner *scanner, TSLexer *lexer) {
    char word[MAX_NAME] = "";
    bool has_colon = false;
    bool is_file = false;
    unsigned braces = 0;
    bool has_target = false;

    for (; !is_target_end(lexer->lookahead) || lexer->lookahead == '{' || braces > 0; has_target = true) {
        int32_t c = lexer->lookahead;
        if (lexer->eof(lexer)) return found(lexer, LITERAL);

        if (c == '{') {
            braces += pass_run(lexer, '{');
            if (braces < 2) return found(lexer, LITERAL);
            continue;
        }

        if (c == '}') braces--;

        if (is_of_word(c)) {
            read_word(lexer, word);
            is_file = has_colon && is_one_of(FILES, word);
            has_colon = has_colon || lexer->lookahead == ':';
            continue;
        }

        advance(lexer);
    }

    Search search = {.goal = IN_LINK, .links = 1};
    bool has_text = lexer->lookahead == '|';

    if (lexer->lookahead == ']') {
        advance(lexer);
        if (lexer->lookahead != ']') return found(lexer, LITERAL);
    } else if (!has_text || !find(scanner, lexer, &search)) {
        return found(lexer, LITERAL);
    }

    if (!has_target || scanner->depth == MAX_DEPTH) return found(lexer, LITERAL);

    open(scanner, is_file ? IN_FILE : IN_LINK, 0);

    return found(lexer, is_file ? FILE_LINK : LINK);
}

static bool is_protocol(TSLexer *lexer, const char *word) {
    if (lexer->lookahead != ':') return false;

    advance(lexer);

    return strcmp(word, "mailto") == 0 || (is_one_of(PROTOCOLS, word) && pass(lexer, "//"));
}

static bool scan_brackets(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    advance(lexer);

    if (lexer->lookahead == '[' && valid[LINK]) {
        advance(lexer);
        return scan_link(scanner, lexer);
    }

    char word[MAX_NAME];
    bool is_url = false;
    Search search = {.goal = IN_EXTERNAL};

    if (lexer->lookahead == '/') {
        is_url = pass(lexer, "//");
    } else if (lexer->lookahead == '{') {
        search.braces[0] = pass_run(lexer, '{');
        search.open_braces = 1;
        is_url = search.braces[0] >= 2;
    } else {
        read_word(lexer, word);
        is_url = is_protocol(lexer, word);
    }

    if (valid[EXTERNAL] && is_url && scanner->depth < MAX_DEPTH && find(scanner, lexer, &search)) {
        open(scanner, IN_EXTERNAL, 0);
        return found(lexer, EXTERNAL);
    }

    return found(lexer, LITERAL);
}

static bool has_format(const Scanner *scanner, Kind kind) {
    for (unsigned i = depth_of_line(scanner); i < scanner->depth; i++) {
        if (scanner->frames[i].kind == kind) return true;
    }

    return false;
}

static bool close_format(Scanner *scanner, TSLexer *lexer, Kind kind) {
    while (scanner->frames[scanner->depth - 1].kind != kind) scanner->depth--;
    scanner->depth--;

    return found(lexer, kind == IN_BOLD ? BOLD_END : ITALIC_END);
}

static bool open_format(Scanner *scanner, TSLexer *lexer, Kind kind) {
    if (scanner->depth == MAX_DEPTH) return found(lexer, LITERAL);
    open(scanner, kind, 0);

    return found(lexer, kind == IN_BOLD ? BOLD : ITALIC);
}

// `''` is italic, `'''` is bold and `'''''` is both. In `l'''amour''` the first `'` is an apostrophe.
static bool scan_quotes(Scanner *scanner, TSLexer *lexer, unsigned length) {
    bool in_bold = has_format(scanner, IN_BOLD);
    bool in_italic = has_format(scanner, IN_ITALIC);

    if (length == 4 || length > 5) return found(lexer, LITERAL);
    if (length == 2 && in_italic) return close_format(scanner, lexer, IN_ITALIC);
    if (length == 2) return open_format(scanner, lexer, IN_ITALIC);
    if (length == 3 && in_bold) return close_format(scanner, lexer, IN_BOLD);

    if (length == 5 && (in_bold || in_italic)) {
        return close_format(scanner, lexer, scanner->frames[scanner->depth - 1].kind);
    }

    unsigned next = 0;
    unsigned italics = 0;
    unsigned bolds = 0;

    while (lexer->lookahead != '\n' && !lexer->eof(lexer)) {
        if (lexer->lookahead != '\'') {
            advance(lexer);
            continue;
        }

        unsigned run = pass_run(lexer, '\'');
        if (run >= 2 && next == 0) next = run;
        if (run == 2 || run >= 5) italics++;
        if (run >= 3) bolds++;
    }

    if (length == 5) return open_format(scanner, lexer, next == 3 ? IN_ITALIC : IN_BOLD);
    if (bolds == 0 && italics % 2 == 1 && !in_italic) return found(lexer, LITERAL);

    return open_format(scanner, lexer, IN_BOLD);
}

static bool is_of_url(int32_t c) {
    return c > ' ' && c != '<' && c != '>' && c != '"' && c != '[' && c != ']' && c != '{' && c != '}' &&
           c != 0x3000;
}

static bool scan_url(const Scanner *scanner, TSLexer *lexer) {
    Kind around = kind_of_line(scanner);
    bool is_split = splits(around) || is_table(around);

    lexer->mark_end(lexer);

    while (is_of_url(lexer->lookahead) && !(lexer->lookahead == '|' && is_split)) {
        int32_t c = lexer->lookahead;
        advance(lexer);

        if (c == '\'' && lexer->lookahead == '\'') break;
        if (around == IN_EXTERNAL || !strchr(",;.:!?'", c < 128 ? c : 'a')) lexer->mark_end(lexer);
    }

    return found(lexer, URL);
}

static bool is_special(int32_t c) {
    return c < 128 && strchr("\n<[]{}|'&~_=!:", c) != NULL;
}

// Text goes up to anything that may be something else. `has_text` when some of it was passed already.
static bool scan_text(const Scanner *scanner, TSLexer *lexer, bool has_text) {
    char word[MAX_NAME];
    lexer->result_symbol = PLAIN;

    if (has_text) lexer->mark_end(lexer);

    while (!lexer->eof(lexer) && !is_special(lexer->lookahead)) {
        if (!iswalpha(lexer->lookahead)) {
            advance(lexer);
            lexer->mark_end(lexer);
            has_text = true;
            continue;
        }

        read_word(lexer, word);

        if (lexer->lookahead == ':' && (strcmp(word, "mailto") == 0 || is_one_of(PROTOCOLS, word))) {
            if (is_protocol(lexer, word)) return has_text || scan_url(scanner, lexer);
            lexer->mark_end(lexer);
            return true;
        }

        lexer->mark_end(lexer);
        has_text = true;
    }

    return has_text;
}

// Whether there is nothing else in the line
static bool ends_line(TSLexer *lexer) {
    for (;;) {
        pass_blanks(lexer);

        if (lexer->lookahead == '\n' || lexer->eof(lexer)) return true;
        if (!pass(lexer, "<!--")) return false;

        pass_comment(lexer);
    }
}

// The level of a line that starts with `=`, or 0
static unsigned level_of_line(TSLexer *lexer) {
    unsigned start = pass_run(lexer, '=');
    unsigned end = 0;

    if (ends_line(lexer)) end = start > 2 ? (start - 1) / 2 : 0;
    if (end > 0) return end > 6 ? 6 : end;

    while (lexer->lookahead != '\n' && !lexer->eof(lexer)) {
        if (lexer->lookahead != '=') {
            advance(lexer);
            continue;
        }

        end = pass_run(lexer, '=');
        if (ends_line(lexer)) break;
        end = 0;
    }

    if (end > start) end = start;

    return end > 6 ? 6 : end;
}

static bool scan_heading(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    unsigned level = level_of_line(lexer);
    if (level == 0) return found(lexer, LITERAL);

    if (valid[TABLE_CUT] && kind_of_line(scanner) == IN_OPEN_TABLE) {
        close(scanner);
        return found(lexer, TABLE_CUT);
    }

    if (!valid[HEADING1]) return found(lexer, LITERAL);

    scanner->heading = level;

    return found(lexer, HEADING1 + level - 1);
}

static bool scan_heading_end(Scanner *scanner, TSLexer *lexer) {
    unsigned length = pass_run(lexer, '=');
    if (length != scanner->heading || !ends_line(lexer)) return found(lexer, LITERAL);

    scanner->heading = 0;
    scanner->depth = depth_of_line(scanner);

    return found(lexer, HEADING_END);
}

static bool scan_marker(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    int32_t last = 0;
    unsigned length = 0;

    for (; lexer->lookahead < 128 && lexer->lookahead > ' ' && strchr("*#:;", lexer->lookahead); length++) {
        last = lexer->lookahead;
        advance(lexer);
    }

    lexer->mark_end(lexer);

    if (last == '#' && length == 1 && scanner->is_start && valid[REDIRECT] && iswalpha(lexer->lookahead)) {
        while (iswalpha(lexer->lookahead)) advance(lexer);
        pass_blanks(lexer);
        if (lexer->lookahead == ':') advance(lexer);
        pass_blanks(lexer);
        if (pass(lexer, "[[")) return found(lexer, REDIRECT);
    }

    if (last == ';') {
        scanner->in_term = true;
        scanner->term_depth = depth_of_line(scanner);
    }

    scanner->after_colon = last == ':';

    return found(lexer, last == '*' ? UNORDERED : last == '#' ? ORDERED : DEFINITION);
}

// `|` at the start of a line of a table
static bool scan_table_line(Scanner *scanner, TSLexer *lexer) {
    advance(lexer);
    lexer->mark_end(lexer);

    if (lexer->lookahead == '-') {
        pass_run(lexer, '-');
        return found_here(lexer, ROW);
    }

    if (lexer->lookahead == '+') {
        advance(lexer);
        return found_here(lexer, CAPTION);
    }

    if (lexer->lookahead != '}') return found(lexer, CELL);

    advance(lexer);
    if (lexer->lookahead == '}') return found(lexer, CELL);

    close(scanner);

    return found_here(lexer, TABLE_END);
}

static bool scan_pipe(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    Kind around = kind_of_line(scanner);

    if (splits(around)) {
        if (!valid[PIPE]) return false;

        scanner->depth = depth_of_line(scanner);
        Frame *frame = &scanner->frames[scanner->depth - 1];
        if (around == IN_LINK) frame->kind = IN_LINK_TEXT;
        if (around == IN_PARAMETER) frame->kind = IN_PARAMETER_TEXT;

        advance(lexer);
        return found_here(lexer, PIPE);
    }

    if (is_table(around) && valid[CELL]) {
        if (scanner->at_line_start) {
            scanner->depth = depth_of_line(scanner);
            scanner->in_cells = true;
            return scan_table_line(scanner, lexer);
        }

        advance(lexer);

        if (lexer->lookahead == '|' && scanner->in_cells) {
            advance(lexer);
            scanner->depth = depth_of_line(scanner);
            return found_here(lexer, scanner->in_header ? HEADER : CELL);
        }

        return scan_text(scanner, lexer, true);
    }

    advance(lexer);

    return scan_text(scanner, lexer, true);
}

static bool scan_header(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    bool in_table = is_table(kind_of_line(scanner)) && valid[HEADER];
    bool is_header = in_table && scanner->at_line_start;

    advance(lexer);

    if (!is_header && in_table && scanner->in_header && lexer->lookahead == '!') {
        advance(lexer);
        is_header = true;
    }

    if (!is_header) return scan_text(scanner, lexer, true);

    scanner->in_cells = true;
    scanner->in_header = true;
    scanner->depth = depth_of_line(scanner);

    return found_here(lexer, HEADER);
}

// Something that closes nothing, in a text or in a name
static bool scan_literal(const Scanner *scanner, TSLexer *lexer, const bool *valid) {
    return valid[PLAIN] ? scan_text(scanner, lexer, true) : found(lexer, LITERAL);
}

static bool scan_closing_braces(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    Kind around = kind_of_line(scanner);
    bool is_parameter = around == IN_PARAMETER || around == IN_PARAMETER_TEXT;

    if (is_braces(around) && valid[is_parameter ? PARAMETER_END : TEMPLATE_END]) {
        if (pass(lexer, is_parameter ? "}}}" : "}}")) {
            close(scanner);
            return found_here(lexer, is_parameter ? PARAMETER_END : TEMPLATE_END);
        }

        return scan_literal(scanner, lexer, valid);
    }

    advance(lexer);

    if (is_table(around) && lexer->lookahead == '}' && is_in_braces(scanner) && valid[TABLE_CUT]) {
        close(scanner);
        return found(lexer, TABLE_CUT);
    }

    return scan_literal(scanner, lexer, valid);
}

static bool scan_closing_brackets(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    Kind around = kind_of_line(scanner);
    advance(lexer);

    if (around == IN_EXTERNAL && valid[EXTERNAL_END]) {
        close(scanner);
        return found_here(lexer, EXTERNAL_END);
    }

    if (is_link(around) && valid[LINK_END] && lexer->lookahead == ']') {
        advance(lexer);
        close(scanner);
        return found_here(lexer, LINK_END);
    }

    return scan_literal(scanner, lexer, valid);
}

static bool scan_entity(TSLexer *lexer) {
    advance(lexer);
    if (lexer->lookahead == '#') advance(lexer);

    unsigned length = 0;
    for (; iswalnum(lexer->lookahead); length++) advance(lexer);

    if (length == 0 || lexer->lookahead != ';') return found(lexer, LITERAL);
    advance(lexer);

    return found_here(lexer, ENTITY);
}

// `__TOC__`
static bool scan_switch(TSLexer *lexer) {
    unsigned length = 0;
    if (pass_run(lexer, '_') != 2) return found(lexer, LITERAL);

    for (; iswupper(lexer->lookahead); length++) advance(lexer);

    if (length == 0 || !pass(lexer, "__")) return found(lexer, LITERAL);

    return found_here(lexer, BEHAVIOR_SWITCH);
}

static bool scan_signature(const Scanner *scanner, TSLexer *lexer) {
    unsigned length = 0;

    for (; lexer->lookahead == '~' && length < 5; length++) advance(lexer);

    return length < 3 ? scan_text(scanner, lexer, true) : found_here(lexer, SIGNATURE);
}

static bool is_name_end(int32_t c) {
    return c == '|' || c == '{' || c == '}' || c == '<' || c == '[' || c == ']' || c == '\n';
}

// The name of a template goes up to its arguments, and the one of a function to its `:`
static bool scan_name(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    char word[MAX_NAME];
    unsigned length = 0;
    bool may_be_function = valid[FUNCTION_NAME];

    while (!is_name_end(lexer->lookahead) && !lexer->eof(lexer)) {
        int32_t c = lexer->lookahead;

        if (c == ':' && may_be_function && length > 0) {
            word[length < MAX_NAME ? length : MAX_NAME - 1] = 0;

            if (word[0] == '#' || is_one_of(FUNCTIONS, word)) {
                bool has_names = word[0] == '#' && !is_one_of(POSITIONAL_FUNCTIONS, word);
                if (!has_names) scanner->frames[scanner->depth - 1].kind = IN_FUNCTION;
                return found(lexer, FUNCTION_NAME);
            }

            may_be_function = false;
        }

        if (!is_blank(c) && length < MAX_NAME - 1) word[length] = c < 128 ? (char)towlower(c) : '?';
        if (!is_blank(c)) length++;
        advance(lexer);
        if (!is_blank(c)) lexer->mark_end(lexer);
    }

    return length > 0 ? found(lexer, NAME) : found(lexer, LITERAL);
}

// `a = b`
static bool scan_argument_name(const Scanner *scanner, TSLexer *lexer) {
    bool has_name = false;
    if (kind_of_line(scanner) == IN_FUNCTION) return found(lexer, POSITIONAL);

    while (iswspace(lexer->lookahead)) advance(lexer);

    if (lexer->lookahead == '<') {
        advance(lexer);
        if (pass(lexer, "!--")) {
            pass_comment(lexer);
            return found_here(lexer, COMMENT);
        }

        return found(lexer, POSITIONAL);
    }

    while (!is_name_end(lexer->lookahead) && lexer->lookahead != '=' && !lexer->eof(lexer)) {
        bool is_space = is_blank(lexer->lookahead);
        advance(lexer);
        if (!is_space) has_name = true;
    }

    return has_name && lexer->lookahead == '=' ? found(lexer, NAMED) : found(lexer, POSITIONAL);
}

// The attributes of a cell go up to a single `|` in its line
static bool scan_cell(const Scanner *scanner, TSLexer *lexer) {
    unsigned braces = 0;

    while (!lexer->eof(lexer)) {
        int32_t c = lexer->lookahead;

        if (c == '{') braces++;
        if (c == '}' && braces > 0) braces--;

        if (braces == 0 && (c == '\n' || c == '[')) break;

        advance(lexer);

        if (braces > 0) continue;
        if (c == '!' && lexer->lookahead == '!' && scanner->in_header) break;
        if (c == '<' && !pass(lexer, "!--")) break;
        if (c == '<') pass_comment(lexer);
        if (c == '|') return found(lexer, lexer->lookahead == '|' ? WITHOUT_ATTRIBUTES : WITH_ATTRIBUTES);
    }

    return found(lexer, WITHOUT_ATTRIBUTES);
}

// `thumb`, `100x200px` and `alt=text`
static bool scan_file_option(TSLexer *lexer) {
    char word[MAX_NAME];
    pass_blanks(lexer);
    read_word(lexer, word);
    pass_blanks(lexer);

    const char *unit = word;
    while (iswdigit(*unit) || (*unit == 'x' && iswdigit(unit[1]))) unit++;

    bool is_size = unit > word && strcmp(unit, "px") == 0;
    bool has_value = lexer->lookahead == '=' && is_one_of(VALUED_OPTIONS, word);

    while (has_value && !is_name_end(lexer->lookahead) && !lexer->eof(lexer)) advance(lexer);

    bool is_whole = lexer->lookahead == '|' || lexer->lookahead == ']';
    if (is_whole && (has_value || is_size || is_one_of(OPTIONS, word))) return found_here(lexer, FILE_OPTION);

    return found(lexer, FILE_CAPTION);
}

static bool scan_target(TSLexer *lexer) {
    bool has_text = false;

    for (; !is_target_end(lexer->lookahead) && !lexer->eof(lexer); has_text = true) advance(lexer);

    return has_text && found_here(lexer, LINK_TARGET);
}

// What is between `<pre>` and `</pre>`, or the last if there is nothing
static bool scan_raw(Scanner *scanner, TSLexer *lexer) {
    uint16_t name = scanner->frames[scanner->depth - 1].name;
    char word[MAX_NAME];
    bool has_text = false;

    for (; !lexer->eof(lexer); has_text = true) {
        lexer->mark_end(lexer);

        if (!pass(lexer, "</")) {
            if (lexer->lookahead != '<') advance(lexer);
            continue;
        }

        read_word(lexer, word);
        if (hash(word) == name) break;
    }

    if (has_text) return found(lexer, RAW_TEXT);
    close(scanner);

    return found(lexer, ELEMENT_END);
}

static bool scan_newline(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    advance(lexer);

    if (scanner->is_comment_line && valid[AFTER_COMMENT]) {
        scanner->is_comment_line = false;
        return found_here(lexer, AFTER_COMMENT);
    }

    if (!valid[NEWLINE]) return false;

    scanner->depth = depth_of_line(scanner);
    scanner->heading = 0;
    scanner->in_term = false;

    // A cell goes on in the lines of a template
    if (is_table(kind_of_line(scanner))) {
        scanner->in_cells = false;
        scanner->in_header = false;
    }

    return found_here(lexer, NEWLINE);
}

static bool scan_line_start(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    int32_t c = lexer->lookahead;

    if (c == '-' && valid[RULE]) {
        bool is_rule = pass_run(lexer, '-') >= 4;
        return is_rule ? found_here(lexer, RULE) : scan_text(scanner, lexer, true);
    }

    return c == '=' ? scan_heading(scanner, lexer, valid) : scan_marker(scanner, lexer, valid);
}

static bool scan_inline(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    int32_t c = lexer->lookahead;

    if (c == '|') return scan_pipe(scanner, lexer, valid);
    if (c == '!') return scan_header(scanner, lexer, valid);
    if (c == '}') return scan_closing_braces(scanner, lexer, valid);
    if (c == ']') return scan_closing_brackets(scanner, lexer, valid);
    if (valid[LINK_TARGET]) return scan_target(lexer);
    if (valid[URL] && !valid[PLAIN]) return scan_url(scanner, lexer);
    if (!valid[PLAIN]) return false;

    if (c == '=' && scanner->heading > 0 && valid[HEADING_END]) return scan_heading_end(scanner, lexer);
    if (c == '&') return scan_entity(lexer);
    if (c == '_') return scan_switch(lexer);
    if (c == '~') return scan_signature(scanner, lexer);

    if (c == '\'') {
        unsigned length = pass_run(lexer, '\'');
        return length > 1 ? scan_quotes(scanner, lexer, length) : scan_text(scanner, lexer, true);
    }

    if (c == ':' && scanner->in_term && valid[DEFINITION] && scanner->term_depth == depth_of_line(scanner)) {
        scanner->in_term = false;
        scanner->depth = depth_of_line(scanner);
        advance(lexer);
        return found_here(lexer, DEFINITION);
    }

    if (is_special(c)) advance(lexer);

    return scan_text(scanner, lexer, is_special(c));
}

static bool scan(Scanner *scanner, TSLexer *lexer, const bool *valid) {
    lexer->mark_end(lexer);

    if (valid[RAW_TEXT] && kind_of_line(scanner) == IN_RAW) return scan_raw(scanner, lexer);
    if (valid[POSITIONAL]) return scan_argument_name(scanner, lexer);

    bool has_blank = is_blank(lexer->lookahead);
    while (is_blank(lexer->lookahead)) lexer->advance(lexer, true);

    lexer->mark_end(lexer);

    if (lexer->eof(lexer)) {
        if (!valid[TABLE_CUT] || !is_table(kind_of_line(scanner))) return false;
        close(scanner);
        return found(lexer, TABLE_CUT);
    }

    if (valid[WITHOUT_ATTRIBUTES]) return scan_cell(scanner, lexer);
    if (valid[FILE_CAPTION]) return scan_file_option(lexer);

    int32_t c = lexer->lookahead;

    if (c == '\n') return scan_newline(scanner, lexer, valid);
    if (c == '<') return scan_tag(scanner, lexer, valid);

    if (has_blank && scanner->at_line_start && scanner->depth == 0 && valid[PREFORMATTED]) {
        if (c != '{') return found(lexer, PREFORMATTED);
    }

    if (c == '{') return scan_braces(scanner, lexer, valid);
    if (valid[NAME] && !is_name_end(c)) return scan_name(scanner, lexer, valid);
    if (c == '[') return scan_brackets(scanner, lexer, valid);

    bool is_marker = c < 128 && strchr("*#:;-=", c);
    bool is_line = scanner->at_line_start && !has_blank && valid[UNORDERED];

    return is_line && is_marker ? scan_line_start(scanner, lexer, valid) : scan_inline(scanner, lexer, valid);
}

void *tree_sitter_wikitext_external_scanner_create(void) {
    Scanner *scanner = ts_calloc(1, sizeof(Scanner));
    scanner->is_start = true;
    scanner->at_line_start = true;

    return scanner;
}

void tree_sitter_wikitext_external_scanner_destroy(void *payload) { ts_free(payload); }

unsigned tree_sitter_wikitext_external_scanner_serialize(void *payload, char *buffer) {
    Scanner *scanner = payload;
    unsigned length = offsetof(Scanner, frames) + scanner->depth * sizeof(Frame);
    memcpy(buffer, scanner, length);

    return length;
}

void tree_sitter_wikitext_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
    Scanner *scanner = payload;
    memset(scanner, 0, sizeof(Scanner));
    scanner->is_start = true;
    scanner->at_line_start = true;

    if (length > 0) memcpy(scanner, buffer, length);
}

bool tree_sitter_wikitext_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid_symbols) {
    Scanner *scanner = payload;
    if (!scan(scanner, lexer, valid_symbols) || !valid_symbols[lexer->result_symbol]) return false;

    unsigned symbol = lexer->result_symbol;
    bool is_line = symbol == NEWLINE || symbol == AFTER_COMMENT || symbol == COMMENT || symbol == TABLE_CUT;

    scanner->at_line_start = symbol == NEWLINE || (is_line && scanner->at_line_start);
    scanner->after_colon = symbol == DEFINITION && scanner->after_colon;
    scanner->is_comment_line = symbol == COMMENT && scanner->is_comment_line;
    scanner->is_start = is_line && scanner->is_start;

    return true;
}
