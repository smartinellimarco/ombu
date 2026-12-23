; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Names
(identifier) @variable

((identifier) @variable.builtin
  (#any-of? @variable.builtin "ARGC"
    "ARGIND" "ARGV" "BINMODE" "CONVFMT" "ENVIRON" "ERRNO" "FIELDWIDTHS" "FILENAME" "FNR" "FPAT" "FS"
    "FUNCTAB" "IGNORECASE" "LINT" "NF" "NR" "OFMT" "OFS" "ORS" "PREC" "PROCINFO" "RLENGTH" "ROUNDMODE" "RS"
    "RSTART" "RT" "SUBSEP" "SYMTAB" "TEXTDOMAIN"))

(ns_qualified_name
  (namespace) @namespace)

(param_list
  (identifier) @variable.parameter)

; Functions
(func_def
  name: (identifier) @function)

(func_def
  name: (ns_qualified_name
    (identifier) @function))

(func_call
  name: (identifier) @function)

(func_call
  name: (ns_qualified_name
    (identifier) @function))

((func_call
  name: (identifier) @function.builtin)
  (#any-of? @function.builtin "atan2" "close" "fflush" "mkbool" "system"))

[
  "and"
  "asort"
  "asorti"
  "bindtextdomain"
  "compl"
  "cos"
  "dcgettext"
  "dcngettext"
  "exp"
  "gensub"
  "gsub"
  "index"
  "int"
  "isarray"
  "length"
  "log"
  "lshift"
  "match"
  "mktime"
  "or"
  "patsplit"
  "rand"
  "rshift"
  "sin"
  "split"
  "sprintf"
  "sqrt"
  "srand"
  "strftime"
  "strtonum"
  "sub"
  "substr"
  "systime"
  "tolower"
  "toupper"
  "typeof"
  "xor"
] @function.builtin

[
  (getline_file
    "getline" @function.builtin)
  (getline_input
    "getline" @function.builtin)
  (print_statement
    "print" @function.builtin)
  (printf_statement
    "printf" @function.builtin)
]

; Keywords
[
  "func"
  "function"
] @keyword.function

"return" @keyword.control.return

[
  "case"
  "default"
  "else"
  "if"
  "switch"
] @keyword.control.conditional

[
  "do"
  "for"
  "while"
] @keyword.control.repeat

(for_in_statement
  "in" @keyword.control.repeat)

[
  (break_statement)
  (continue_statement)
] @keyword.control.repeat

[
  (next_statement)
  (nextfile_statement)
  "exit"
] @keyword.control.return

"delete" @keyword

(binary_exp
  "in" @keyword.operator)

[
  "@include"
  "@load"
] @keyword.control.import

"@namespace" @keyword.directive

; BEGIN and END
(pattern
  [
    "BEGIN"
    "BEGINFILE"
    "END"
    "ENDFILE"
  ] @keyword)

; Literals
(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^[^xX]*[.eE]"))

(string) @string

(directive
  (string) @string.special.path)

(escape_sequence) @constant.character.escape

; $1
(field_ref
  "$" @operator)

(field_ref
  "$" @variable.builtin
  (number) @variable.builtin)

(regex) @string.regexp

(regex_flags) @constant.character

; Signs
[
  "!"
  "!="
  "!~"
  "%"
  "%="
  "&&"
  "*"
  "**"
  "*="
  "+"
  "++"
  "+="
  "-"
  "--"
  "-="
  "/="
  "<"
  "<="
  "="
  "=="
  ">"
  ">="
  ">>"
  "^"
  "^="
  "|"
  "|&"
  "||"
  "~"
] @operator

(ternary_exp
  [
    ":"
    "?"
  ] @operator)

[
  (indirect_func_call
    "@" @operator)
  (regex_constant
    "@" @operator)
]

[
  (switch_case
    ":" @punctuation.delimiter)
  (switch_default
    ":" @punctuation.delimiter)
]

[
  ","
  "::"
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line

((program
  .
  (comment) @keyword.directive)
  (#match? @keyword.directive "^#!"))
