; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(variable) @variable

((variable) @constant.builtin
  (#any-of? @constant.builtin "$ENV" "$__loc__" "$__prog_args"))

[
  (index
    (identifier) @variable.other.member)
  (objectkey
    (identifier) @variable.other.member)
]

[
  (break
    (variable) @label)
  (label
    (variable) @label)
]

; Functions
(funcname) @function

((funcname) @function.builtin
  (#any-of? @function.builtin "IN"
    "INDEX" "JOIN" "abs" "acos" "acosh" "add" "all" "any" "arrays" "ascii_downcase" "ascii_upcase" "asin"
    "asinh" "atan" "atan2" "atanh" "booleans" "bsearch" "builtins" "capture" "cbrt" "ceil" "combinations"
    "contains" "copysign" "cos" "cosh" "debug" "del" "delpaths" "drem" "empty" "endswith" "env" "erf"
    "erfc" "error" "exp" "exp10" "exp2" "explode" "expm1" "fabs" "fdim" "finites" "first" "flatten" "floor"
    "fma" "fmax" "fmin" "fmod" "format" "frexp" "from_entries" "fromdate" "fromdateiso8601" "fromjson"
    "fromstream" "gamma" "get_jq_origin" "get_prog_origin" "get_search_list" "getpath" "gmtime" "group_by"
    "gsub" "halt" "halt_error" "has" "hypot" "implode" "in" "index" "indices" "infinite" "input"
    "input_filename" "input_line_number" "inputs" "inside" "isempty" "isfinite" "isinfinite" "isnan"
    "isnormal" "iterables" "j0" "j1" "jn" "join" "keys" "keys_unsorted" "last" "ldexp" "length" "lgamma"
    "lgamma_r" "limit" "localtime" "log" "log10" "log1p" "log2" "logb" "ltrimstr" "map" "map_values"
    "match" "max" "max_by" "min" "min_by" "mktime" "modf" "modulemeta" "nan" "nearbyint" "nextafter"
    "nexttoward" "normals" "not" "now" "nth" "nulls" "numbers" "objects" "path" "paths" "pick" "pow"
    "pow10" "range" "recurse" "remainder" "repeat" "reverse" "rindex" "rint" "round" "rtrimstr" "scalars"
    "scalb" "scalbln" "scan" "select" "setpath" "significand" "sin" "sinh" "sort" "sort_by" "split"
    "splits" "sqrt" "startswith" "stderr" "strflocaltime" "strftime" "strings" "strptime" "sub" "tan"
    "tanh" "test" "tgamma" "to_entries" "todate" "todateiso8601" "tojson" "tonumber" "tostream" "tostring"
    "transpose" "trunc" "truncate_stream" "type" "unique" "unique_by" "until" "utf8bytelength" "values"
    "walk" "while" "with_entries" "y0" "y1" "yn"))

(funcdef
  name: (identifier) @function)

[
  (funcdefargs
    (identifier) @variable.parameter)
  (funcdefargs
    (variable) @variable.parameter)
]

; @csv, @base64 "…"
(format) @attribute

; Literals
[
  (raw_string)
  (string)
] @string

(string
  (format) @attribute)

[
  (objectkeyval
    .
    (string) @variable.other.member)
  (objectpattern
    .
    (string) @variable.other.member)
]

(index
  (string) @variable.other.member)

(escape_sequence) @constant.character.escape

(string_interp) @none

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "[.]|^[0-9]+[eE]"))

(boolean) @constant.builtin.boolean

(null) @constant.builtin

; Keywords
[
  "as"
  "label"
] @keyword

"def" @keyword.function

[
  "import"
  "include"
  "module"
] @keyword.control.import

(import_
  "as" @keyword.control.import
  (identifier) @namespace)

[
  "elif"
  "else"
  "end"
  "if"
  "then"
] @keyword.control.conditional

[
  "break"
  "foreach"
  "reduce"
] @keyword.control.repeat

[
  "catch"
  "try"
] @keyword.control.exception

[
  "and"
  "or"
] @keyword.operator

; Signs
[
  "!="
  "%"
  "%="
  "*"
  "*="
  "+"
  "+="
  "-"
  "-="
  "/"
  "//"
  "//="
  "/="
  "<"
  "<="
  "="
  "=="
  ">"
  ">="
  "?"
  "?//"
  "|"
  "|="
  (recurse)
] @operator

(identity) @variable.builtin

[
  ","
  "."
  ":"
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

(string_interp
  [
    "\\("
    ")"
  ] @punctuation.special)

(comment) @comment.line
