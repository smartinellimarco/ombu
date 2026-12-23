; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

; Nodes and what they say
(node
  name: (identifier) @type)

(path_node
  name: (identifier) @type)

[
  (node
    label: (identifier) @label)
  (property
    label: (identifier) @label)
  (memory_reservation
    label: (identifier) @label)
]

(unit_address) @constant.numeric.integer

[
  (property
    name: (identifier) @variable.other.member)
  (delete_property
    name: (identifier) @variable.other.member)
]

(delete_node
  name: (identifier) @type)

(reference
  "&" @operator)

(reference
  label: (identifier) @label)

(reference
  [
    "&{"
    "}"
  ] @punctuation.special)

(integer_cells
  (identifier) @constant)

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

(call_expression
  function: (identifier) @function.macro)

; Literals
[
  (string_literal)
  (byte_string_literal)
] @string

(escape_sequence) @constant.character.escape

(integer_literal) @constant.numeric.integer

[
  (preproc_include
    path: (string_literal) @string.special.path)
  (dtsi_include
    path: (string_literal) @string.special.path)
  (incbin
    filename: (string_literal) @string.special.path)
]

(system_lib_string) @string.special.path

; Directives
[
  (file_version)
  (plugin)
  "/bits/"
  "/delete-node/"
  "/delete-property/"
  "/memreserve/"
  "/omit-if-no-ref/"
] @keyword.directive

[
  "/incbin/"
  "/include/"
  "#include"
] @keyword.control.import

[
  "#define"
  "#elif"
  "#elifdef"
  "#elifndef"
  "#else"
  "#endif"
  "#if"
  "#ifdef"
  "#ifndef"
  "#undef"
  "defined"
] @keyword.directive

[
  (preproc_def
    name: (identifier) @constant)
  (preproc_undef
    name: (identifier) @constant)
  (preproc_ifdef
    name: (identifier) @constant)
]

(preproc_function_def
  name: (identifier) @function.macro)

(preproc_params
  (identifier) @variable.parameter)

; Signs
[
  "!"
  "!="
  "%"
  "&&"
  "*"
  "+"
  "-"
  "/"
  "<<"
  "<="
  "="
  "=="
  ">="
  ">>"
  "?"
  "^"
  "|"
  "||"
  "~"
] @operator

(binary_expression
  [
    "&"
    "<"
    ">"
  ] @operator)

[
  ","
  ":"
  ";"
  "@"
] @punctuation.delimiter

(conditional_expression
  ":" @operator)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(integer_cells
  [
    "<"
    ">"
  ] @punctuation.bracket)

(reference
  [
    "&{"
    "}"
  ] @punctuation.special)

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))
