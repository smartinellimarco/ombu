; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

(preprocessor_comment) @comment.block

((preprocessor_comment) @comment.line
  (#match? @comment.line "^//"))

; Resources: the last name is what is set, and the ones before are where
(component) @namespace

(components
  (component) @variable.other.member
  .)

(resource_value) @string

((resource_value) @constant.numeric.integer
  (#match? @constant.numeric.integer "^\\s*-?[0-9]+\\s*$"))

((resource_value) @constant.numeric.float
  (#match? @constant.numeric.float "^\\s*-?[0-9]*[.][0-9]+\\s*$"))

((resource_value) @constant.numeric
  (#match? @constant.numeric "^\\s*(\\[[0-9]+\\])?(#[0-9a-fA-F]{3,16}|rgba?:[0-9a-fA-F/]+)\\s*$"))

((resource_value) @constant.builtin.boolean
  (#match? @constant.builtin.boolean "^\\s*(?i)(true|false|yes|no|on|off)\\s*$"))

; A macro
((resource_value) @constant
  (#match? @constant "^\\s*[A-Z_][A-Z0-9_]+\\s*$"))

(escape_sequence) @constant.character.escape

[
  (any_component)
  "*"
] @string.regexp

; Directives
"#include" @keyword.control.import

(include_directive
  (string) @string.special.path)

[
  (directive)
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
] @keyword.directive

(identifier) @constant

(define_function_directive
  name: (identifier) @function.macro)

(parameters
  (identifier) @variable.parameter)

(expansion) @string

((expansion) @constant.numeric.integer
  (#match? @constant.numeric.integer "^-?[0-9]+\\s*$"))

((expansion) @constant.numeric
  (#match? @constant.numeric "^#[0-9a-fA-F]{3,16}\\s*$"))

((expansion) @constant
  (#match? @constant "^[A-Z_][A-Z0-9_]*\\s*$"))

[
  (elif_directive
    condition: (expansion) @constant)
  (if_directive
    condition: (expansion) @constant)
]

; Signs
"..." @operator

[
  ","
  "."
  ":"
] @punctuation.delimiter

[
  "("
  ")"
] @punctuation.bracket
