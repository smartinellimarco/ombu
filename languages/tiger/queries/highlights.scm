; From nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @variable.builtin
  (#eq? @variable.builtin "self"))

(type_identifier) @type

((type_identifier) @type.builtin
  (#any-of? @type.builtin "int" "string" "Object"))

(type_declaration
  name: (identifier) @type)

(class_declaration
  name: (identifier) @type)

(field_identifier) @variable.other.member

(field_declaration
  name: (identifier) @variable.other.member)

(parameters
  name: (identifier) @variable.parameter)

; Functions
[
  (function_declaration
    name: (identifier) @function)
  (primitive_declaration
    name: (identifier) @function)
]

(method_declaration
  name: (identifier) @function.method)

(function_call
  function: (identifier) @function)

(function_call
  function: (identifier) @function.builtin
  (#any-of? @function.builtin
    "chr" "concat" "exit" "flush" "getchar" "not" "ord" "print" "print_err" "print_int" "size" "strcmp"
    "streq" "substring"))

(method_call
  method: (identifier) @function.method)

; What the compiler makes of its own templates
[
  "_cast"
  "_chunks"
  "_exp"
  "_lvalue"
  "_namety"
] @function.macro

; Words
[
  "array"
  "class"
  "extends"
  "type"
  "var"
] @keyword.storage.type

[
  "function"
  "method"
  "primitive"
] @keyword.function

[
  "end"
  "in"
  "let"
  "of"
] @keyword

"new" @keyword.operator

"import" @keyword.control.import

[
  "do"
  "for"
  "to"
  "while"
  (break_expression)
] @keyword.control.repeat

[
  "else"
  "if"
  "then"
] @keyword.control.conditional

; Values
(nil_literal) @constant.builtin

(integer_literal) @constant.numeric.integer

(string_literal) @string

(escape_sequence) @constant.character.escape

(import_declaration
  file: (string_literal) @string.special.path)

; Signs
[
  "->"
  "="
  (operator)
] @operator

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

(comment) @comment.block
