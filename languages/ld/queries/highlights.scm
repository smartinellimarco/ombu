; From Helix (MPL-2.0).

[
  (NAME)
  (SYMBOLNAME)
  (LNAME)
] @variable

[
  (filename)
  (wildcard_name)
] @string.special.path

(filename
  (NAME) @string.special.path)

; . and what the linker has
((NAME) @variable.builtin
  (#eq? @variable.builtin "."))

((SYMBOLNAME) @variable.builtin
  (#eq? @variable.builtin "."))

[
  "CONSTRUCTORS"
  "CREATE_OBJECT_SYMBOLS"
  "LINKER_VERSION"
  "SIZEOF_HEADERS"
] @constant.builtin

; Regions, sections and segments
(memory_spec
  .
  (NAME) @namespace)

(attributes_string
  (NAME) @constant.builtin)

[
  (memspec
    (NAME) @namespace)
  (memspec_at
    (NAME) @namespace)
]

(section
  .
  (NAME) @label)

(section_name_spec
  (wildcard_maybe_reverse
    (wildcard_maybe_exclude
      (wildcard_name) @label)))

[
  (phdr
    .
    (NAME) @label)
  (phdr_opt
    (NAME) @label)
]

(phdr_type
  (exp
    (SYMBOLNAME) @type.builtin))

(VERS_TAG) @label

(VERS_IDENTIFIER) @variable

; Literals
((NAME) @string
  (#match? @string "^\""))

(INT) @constant.numeric.integer

; Commands, and functions
[
  "AFTER"
  "ALIGN_WITH_INPUT"
  "AS_NEEDED"
  "AT"
  "BEFORE"
  "BIND"
  "BLOCK"
  "COPY"
  "DSECT"
  "ENTRY"
  "EXTERN"
  "FLOAT"
  "FORCE_COMMON_ALLOCATION"
  "FORCE_GROUP_ALLOCATION"
  "GROUP"
  "HLL"
  "INFO"
  "INHIBIT_COMMON_ALLOCATION"
  "INPUT"
  "INPUT_SECTION_FLAGS"
  "LD_FEATURE"
  "MAP"
  "MEMORY"
  "NOCROSSREFS"
  "NOCROSSREFS_TO"
  "NOFLOAT"
  "NOLOAD"
  "ONLY_IF_RO"
  "ONLY_IF_RW"
  "OUTPUT"
  "OUTPUT_ARCH"
  "OUTPUT_FORMAT"
  "OVERLAY"
  "PHDRS"
  "READONLY"
  "REGION_ALIAS"
  "SEARCH_DIR"
  "SECTIONS"
  "SPECIAL"
  "STARTUP"
  "SUBALIGN"
  "SYSLIB"
  "TARGET"
  "TYPE"
  "VERSION"
  "extern"
  "global"
  "l"
  "len"
  "local"
  "o"
  "org"
] @keyword

"INCLUDE" @keyword.control.import

[
  "ABSOLUTE"
  "ADDR"
  "ALIGN"
  "ALIGNOF"
  "ASCIZ"
  "ASSERT"
  "BYTE"
  "CONSTANT"
  "DATA_SEGMENT_ALIGN"
  "DATA_SEGMENT_END"
  "DATA_SEGMENT_RELRO_END"
  "DEFINED"
  "EXCLUDE_FILE"
  "FILL"
  "HIDDEN"
  "KEEP"
  "LENGTH"
  "LOADADDR"
  "LOG2CEIL"
  "LONG"
  "MAX"
  "MIN"
  "NEXT"
  "ORIGIN"
  "PROVIDE"
  "PROVIDE_HIDDEN"
  "QUAD"
  "REVERSE"
  "SEGMENT_START"
  "SHORT"
  "SIZEOF"
  "SORT"
  "SORT_BY_ALIGNMENT"
  "SORT_BY_INIT_PRIORITY"
  "SORT_BY_NAME"
  "SORT_NONE"
  "SQUAD"
] @function.builtin

(origin_spec
  [
    "ORIGIN"
    "org"
    "o"
  ] @keyword)

(length_spec
  [
    "LENGTH"
    "len"
    "l"
  ] @keyword)

; Signs
[
  (assign_op)
  "!"
  "!="
  "%"
  "&"
  "&&"
  "*"
  "+"
  "-"
  "/"
  "<"
  "<<"
  "<="
  "="
  "=="
  ">"
  ">="
  ">>"
  "?"
  "^"
  "|"
  "||"
  "~"
] @operator

[
  ","
  ":"
  ";"
  (separator)
] @punctuation.delimiter

[
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.block

(preprocessor) @keyword.directive

(macro_call
  name: (NAME) @function.macro)
