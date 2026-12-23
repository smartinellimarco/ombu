; From Helix (MPL-2.0).

(variable_identifier) @variable

((variable_identifier) @constant
  (#match? @constant "^[A-Z][A-Z\\d_]+$"))

; Types
(class_identifier) @type

[
  (primitive_type)
  (reference_type)
] @type.builtin

(duration_identifier) @type

; Functions
(function_definition
  name: (_) @function)

(method_definition
  name: (_) @function.method)

[
  (method_definition
    "@construct" @constructor)
  (method_definition
    "@destruct" @constructor)
]

(function_call
  .
  (variable_identifier) @function)

(member_identifier
  (_)
  .
  (variable_identifier) @variable.other.member)

(function_call
  .
  (member_identifier
    (_)
    .
    (variable_identifier) @function.method))

(function_call
  .
  (member_identifier
    .
    _
    .
    (variable_identifier) @function.method
    .))

[
  (function_definition
    parameter: (variable_declaration
      (variable_identifier) @variable.parameter))
  (method_definition
    parameter: (variable_declaration
      (variable_identifier) @variable.parameter))
]

"spork" @keyword

; Keywords
[
  "class"
  "interface"
] @keyword.storage.type

[
  "fun"
  "function"
  "@operator"
] @keyword.function

[
  "const"
  "global"
  "private"
  "protected"
  "public"
  "pure"
  "static"
] @keyword.storage.modifier

[
  "extends"
  "implements"
] @keyword

"@import" @keyword.control.import

[
  "else"
  "if"
  "switch"
] @keyword.control.conditional

[
  "do"
  "for"
  "repeat"
  "until"
  "while"
  (control_structure_keyword)
] @keyword.control.repeat

"return" @keyword.control.return

"new" @keyword.operator

[
  "me"
  "super"
  "this"
  (global_unit_generator)
] @variable.builtin

; Literals
(string) @string

(import_expression
  (string) @string.special.path)

(escape_character) @constant.character.escape

[
  (hexidecimal)
  (int)
] @constant.numeric.integer

(float) @constant.numeric.float

(boolean_literal_value) @constant.builtin.boolean

(special_literal_value) @constant.builtin

; Signs
[
  (chuck_operator)
  (operator)
  "!"
  "$"
  "++"
  "-"
  "--"
  "::"
  "@"
  "~"
] @operator

(for_each_loop
  ":" @punctuation.delimiter)

(ternary_expression
  [
    "?"
    ":"
  ] @operator)

[
  ","
  "."
  ";"
] @punctuation.delimiter

[
  "#("
  "%("
  "("
  ")"
  "<<<"
  ">>>"
  "@("
  "["
  "]"
  "[]"
  "{"
  "}"
] @punctuation.bracket

(line_comment) @comment.line

(block_comment) @comment.block

"@doc" @attribute
