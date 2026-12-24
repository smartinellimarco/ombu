#include "tree_sitter/parser.h"

#include <string.h>

enum TokenType {
  FILE_LINE,
  SECTION_LINE,
  CONTENTS_LINE,
  TITLE_LINE,
  SYMBOL_LINE,
  DUMP_LINE,
  MODULE_LINE,
  INSTRUCTION_LINE,
  RELOCATION_LINE,
  MEMORY_LINE,
  DUMPED_LINE,
  LOCATION_LINE,
  FUNCTION_LINE,
  SKIPPED_LINE,
  ROW_LINE,
  SOURCE_LINE,
  PATH,
  SYMBOL_NAME,
  BYTES,
  DUMPED_BYTES,
  RECOVERY,
};

// As much of a line as it takes to tell what it is
#define LONGEST 1024

typedef struct {
  char text[LONGEST + 1];
  unsigned length;
} Line;

void *tree_sitter_objdump_external_scanner_create(void) { return NULL; }

void tree_sitter_objdump_external_scanner_destroy(void *payload) {}

unsigned tree_sitter_objdump_external_scanner_serialize(void *payload, char *buffer) { return 0; }

void tree_sitter_objdump_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {}

static bool is_blank(int32_t c) { return c == ' ' || c == '\t' || c == '\r'; }

static bool is_digit(int32_t c) { return c >= '0' && c <= '9'; }

static bool is_hex(int32_t c) { return is_digit(c) || (c >= 'a' && c <= 'f') || (c >= 'A' && c <= 'F'); }

static bool at_end(TSLexer *lexer) { return lexer->lookahead == '\n' || lexer->eof(lexer); }

static void advance(TSLexer *lexer) { lexer->advance(lexer, false); }

static const char *skip_blanks(const char *at) {
  while (is_blank(*at)) {
    at++;
  }

  return at;
}

static bool starts(const char *text, const char *with) { return strncmp(text, with, strlen(with)) == 0; }

static bool has(const char *text, const char *part) {
  for (; *text; text++) {
    if (starts(text, part)) {
      return true;
    }
  }

  return false;
}

static void read_line(TSLexer *lexer, Line *line) {
  line->length = 0;

  while (!at_end(lexer)) {
    if (line->length < LONGEST) {
      line->text[line->length++] = lexer->lookahead < 128 ? (char)lexer->lookahead : '?';
    }

    advance(lexer);
  }

  while (line->length > 0 && is_blank(line->text[line->length - 1])) {
    line->length--;
  }

  line->text[line->length] = 0;
}

static const char *skip_address(const char *at) {
  if (starts(at, "0x")) {
    at += 2;
  }

  while (is_hex(*at)) {
    at++;
  }

  return at;
}

// A group of bytes is of two, four, eight or sixteen digits. It gives where it ends, or null.
static const char *skip_group(const char *at) {
  const char *end = at;

  while (is_hex(*end)) {
    end++;
  }

  unsigned length = (unsigned)(end - at);
  bool is_group = length == 2 || length == 4 || length == 8 || length == 16;

  return is_group && (is_blank(*end) || !*end) ? end : NULL;
}

// `13 d3 ff ff  1e d3 ff ff  ........`: the bytes of a memory are in columns, and more than an instruction has.
static bool is_memory(const char *at) {
  unsigned groups = 0;
  bool has_columns = false;

  while (true) {
    const char *next = skip_blanks(at);
    const char *end = skip_group(next);

    if (!end) {
      return groups >= 8 && has_columns;
    }

    has_columns = has_columns || (groups > 0 && next - at == 2);
    groups++;
    at = end;
  }
}

static bool is_relocation(const char *at) {
  if (starts(at, "R_") || starts(at, "IMAGE_REL_")) {
    return true;
  }

  for (; *at && !is_blank(*at); at++) {
    if (starts(at, "_RELOC_")) {
      return true;
    }
  }

  return false;
}

// `/src/main.c:12`, and maybe ` (discriminator 3)`
static bool is_location(const char *text, unsigned length) {
  const char *end = text + length;

  if (end > text && end[-1] == ')') {
    while (end > text && *end != '(') {
      end--;
    }

    if (!starts(end, "(discriminator ")) {
      return false;
    }

    end--;
  }

  const char *number = end;

  while (number > text && is_digit(number[-1])) {
    number--;
  }

  return number < end && number - text > 1 && number[-1] == ':' && !is_blank(number[-2]);
}

static bool is_title(const char *text) {
  static const char *titles[] = {
    "architecture: ",  "DYNAMIC RELOCATION RECORDS", "DYNAMIC SYMBOL TABLE:", "Dynamic Section:",
    "In archive ",     "Program Header:",            "RELOCATION RECORDS FOR ", "SYMBOL TABLE:",
    "Sections:",       "start address ",             "Version References:",    "Version definitions:",
  };

  for (unsigned i = 0; i < sizeof(titles) / sizeof(titles[0]); i++) {
    if (starts(text, titles[i])) {
      return true;
    }
  }

  return false;
}

// A line with an address, or `SOURCE_LINE` if it has none
static enum TokenType kind_of_address(const char *text, char last) {
  if (starts(text, "=>") || starts(text, "->")) {
    text = skip_blanks(text + 2);
  }

  const char *end = skip_address(text);
  const char *next = skip_blanks(end);
  long digits = end - text;
  bool is_long = digits >= 8 || starts(text, "0x");

  if (digits == 0) {
    return SOURCE_LINE;
  }

  if (*end == ':' && (is_blank(end[1]) || !end[1])) {
    next = skip_blanks(end + 1);

    if (is_relocation(next)) {
      return RELOCATION_LINE;
    }

    return is_memory(next) ? MEMORY_LINE : INSTRUCTION_LINE;
  }

  if (*next == '<' && next > end) {
    return last == ':' ? SYMBOL_LINE : INSTRUCTION_LINE;
  }

  return is_long && (*end == '\t' || next - end > 1) ? INSTRUCTION_LINE : SOURCE_LINE;
}

static enum TokenType kind_of(const Line *line, const bool *valid, bool is_under, bool is_indented) {
  const char *text = line->text;
  unsigned length = line->length;
  char last = length > 0 ? text[length - 1] : 0;

  if (has(text, ":") && has(text, "file format ")) {
    return FILE_LINE;
  }

  if (valid[ROW_LINE] && !valid[RECOVERY] && is_under) {
    return ROW_LINE;
  }

  if (starts(text, "Disassembly of section ")) {
    return SECTION_LINE;
  }

  if (starts(text, "Contents of section ")) {
    return CONTENTS_LINE;
  }

  if (starts(text, "Dump of assembler code for function ")) {
    return DUMP_LINE;
  }

  if (is_title(text)) {
    return TITLE_LINE;
  }

  if (strcmp(text, "...") == 0) {
    return SKIPPED_LINE;
  }

  // ` 2000 01000200 68656c6c  ....hell`
  if (valid[DUMPED_LINE] && !valid[RECOVERY] && is_under && is_hex(text[0]) && skip_group(skip_blanks(skip_address(text)))) {
    return DUMPED_LINE;
  }

  enum TokenType kind = kind_of_address(text, last);

  if (kind != SOURCE_LINE) {
    return kind;
  }

  if (starts(text, "; ")) {
    text += 2;
    length -= 2;
  }

  if (is_location(text, length)) {
    return LOCATION_LINE;
  }

  if (length > 3 && strcmp(text + length - 3, "():") == 0) {
    return FUNCTION_LINE;
  }

  if (last == ':' && !is_indented && has(text, "`")) {
    return MODULE_LINE;
  }

  return SOURCE_LINE;
}

// The path of `a.c:12` and of `C:\a.exe:  file format`: it goes up to the last colon.
static bool scan_path(TSLexer *lexer) {
  bool is_path = false;

  if (lexer->lookahead == ';') {
    return false;
  }

  while (!at_end(lexer)) {
    if (lexer->lookahead == ':') {
      lexer->mark_end(lexer);
      is_path = true;
    }

    advance(lexer);
  }

  lexer->result_symbol = PATH;
  return is_path;
}

// `operator<<`: its signs don't open nor close anything.
static void skip_operator(TSLexer *lexer) {
  int32_t sign = lexer->lookahead;
  bool is_angle = sign == '<' || sign == '>';

  if (!is_angle && sign != '-' && sign != '+') {
    return;
  }

  advance(lexer);

  // `->` is the longest of them, and the `>` after it closes the name
  if (!is_angle) {
    if (lexer->lookahead == sign || lexer->lookahead == '=' || (sign == '-' && lexer->lookahead == '>')) {
      advance(lexer);
    }

    return;
  }

  while (lexer->lookahead == sign || lexer->lookahead == '=' || lexer->lookahead == '>') {
    advance(lexer);
  }
}

// `std::vector<int>::size() const+0x4>`: it goes up to its `>`, and the offset isn't of it.
static bool scan_symbol_name(TSLexer *lexer) {
  static const char operator[] = "operator";
  unsigned matched = 0;
  unsigned depth = 0;
  bool any = false;
  int32_t before = 0;

  lexer->result_symbol = SYMBOL_NAME;

  while (!at_end(lexer)) {
    int32_t c = lexer->lookahead;

    if (matched == sizeof(operator) - 1) {
      matched = 0;
      skip_operator(lexer);
      before = 0;
      continue;
    }

    if (depth == 0 && (c == '+' || c == '-')) {
      lexer->mark_end(lexer);
      advance(lexer);

      if (is_digit(lexer->lookahead)) {
        while (is_hex(lexer->lookahead) || lexer->lookahead == 'x') {
          advance(lexer);
        }

        if (lexer->lookahead == '>' || lexer->lookahead == '\r' || at_end(lexer)) {
          return any;
        }
      }

      any = true;
      before = c;
      continue;
    }

    if (c == '>' && depth == 0 && before != '-') {
      break;
    }

    if (c == '<') {
      depth++;
    } else if (c == '>' && before != '-') {
      depth--;
    }

    matched = c == operator[matched] ? matched + 1 : 0;
    any = true;
    before = c;
    advance(lexer);
  }

  lexer->mark_end(lexer);
  return any;
}

// `48 83 ec 08`, and `d503201f`. A tab, two spaces or nothing follow them, and two groups of eight can be
// that far. `fadd   %st` isn't one.
static bool scan_bytes(TSLexer *lexer) {
  unsigned groups = 0;
  unsigned blanks = 0;
  bool has_digit = false;
  bool are_pairs = true;

  while (is_hex(lexer->lookahead) && groups < 16 && (blanks < 2 || (blanks == 2 && are_pairs))) {
    unsigned length = 0;

    while (is_hex(lexer->lookahead)) {
      has_digit = has_digit || is_digit(lexer->lookahead);
      length++;
      advance(lexer);
    }

    bool is_group = length == 2 || length == 4 || length == 8 || length == 16;

    if (!is_group || (!is_blank(lexer->lookahead) && !at_end(lexer))) {
      break;
    }

    lexer->mark_end(lexer);
    are_pairs = are_pairs && length == 2;
    blanks = 0;
    groups++;

    while (lexer->lookahead == ' ') {
      blanks++;
      advance(lexer);
    }
  }

  return groups > 1 || (groups == 1 && (has_digit || at_end(lexer) || (blanks > 0 && lexer->lookahead == '\t')));
}

// An empty token at the start of a line, that says what it is
static bool scan_line(TSLexer *lexer, const bool *valid, unsigned breaks, bool is_indented) {
  Line line;

  lexer->mark_end(lexer);
  read_line(lexer, &line);
  lexer->result_symbol = kind_of(&line, valid, breaks == 1, is_indented);

  return line.length > 0;
}

bool tree_sitter_objdump_external_scanner_scan(void *payload, TSLexer *lexer, const bool *valid) {
  bool starts_line = lexer->get_column(lexer) == 0;
  bool is_indented = false;
  unsigned breaks = 0;

  while (is_blank(lexer->lookahead) || lexer->lookahead == '\n') {
    is_indented = lexer->lookahead != '\n';
    breaks += lexer->lookahead == '\n';
    lexer->advance(lexer, true);
  }

  if (valid[SOURCE_LINE] && (breaks > 0 || starts_line)) {
    return scan_line(lexer, valid, breaks, is_indented);
  }

  if (breaks > 0 || valid[RECOVERY]) {
    return false;
  }

  if (valid[PATH]) {
    return scan_path(lexer);
  }

  if (valid[DUMPED_BYTES] && is_hex(lexer->lookahead)) {
    lexer->result_symbol = DUMPED_BYTES;
    scan_bytes(lexer);
    return true;
  }

  if (valid[BYTES] && is_hex(lexer->lookahead)) {
    lexer->result_symbol = BYTES;
    return scan_bytes(lexer);
  }

  return valid[SYMBOL_NAME] && scan_symbol_name(lexer);
}
