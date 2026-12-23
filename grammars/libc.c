// What some scanners call and isn't in `runtime.txt`, what tree-sitter gives a grammar
// (https://github.com/tree-sitter/tree-sitter/blob/master/lib/src/wasm/stdlib-symbols.txt). The
// linker keeps only what each one uses.

void *stderr;
void *stdout;

int isalnum(int c) {
    return (c >= '0' && c <= '9') || ((c | 32) >= 'a' && (c | 32) <= 'z');
}

int isalpha(int c) {
    return (c | 32) >= 'a' && (c | 32) <= 'z';
}

int isdigit(int c) {
    return c >= '0' && c <= '9';
}

int isxdigit(int c) {
    return isdigit(c) || ((c | 32) >= 'a' && (c | 32) <= 'f');
}

int isspace(int c) {
    return c == ' ' || (c >= '\t' && c <= '\r');
}

int isupper(int c) {
    return c >= 'A' && c <= 'Z';
}

int islower(int c) {
    return c >= 'a' && c <= 'z';
}

int ispunct(int c) {
    return c > ' ' && c < 127 && !isalnum(c);
}

int toupper(int c) {
    return islower(c) ? c - 32 : c;
}

int tolower(int c) {
    return isupper(c) ? c + 32 : c;
}

int iswcntrl(int c) {
    return c < 32 || (c >= 127 && c < 160) || c == 0x2028 || c == 0x2029;
}

int iswpunct(int c) {
    return ispunct(c);
}

char *strchr(const char *text, int c) {
    for (; *text != (char)c; text++) {
        if (!*text) {
            return 0;
        }
    }

    return (char *)text;
}

int fprintf(void *file, const char *format, ...) {
    return 0;
}

int printf(const char *format, ...) {
    return 0;
}

int puts(const char *text) {
    return 0;
}

int fputs(const char *text, void *file) {
    return 0;
}

int fputc(int c, void *file) {
    return c;
}

int putchar(int c) {
    return c;
}

int fflush(void *file) {
    return 0;
}

// The grammar fails, and the editor goes on.
void exit(int code) {
    __builtin_trap();
}

void abort(void) {
    __builtin_trap();
}

void __assert_fail(const char *said, const char *file, int line, const char *function) {
    __builtin_trap();
}
