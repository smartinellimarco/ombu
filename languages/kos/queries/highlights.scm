; From nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

(parameter
  parameter: (identifier) @variable.parameter)

(argument_list
  argument: (identifier) @variable.parameter)

(property_identifier) @variable.other.member

(data_member
  name: (identifier) @variable.other.member)

(property
  property: (property_identifier) @function.method
  (function_literal))

(invocation
  .
  name: (identifier) @function)

(invocation
  .
  (refinement
    property: (property_identifier) @function.method))

; values -> sort
(_
  "->"
  .
  [
    (identifier) @function
    (refinement
      property: (property_identifier) @function.method)
  ])

(function_decl
  name: (identifier) @function)

(class_member
  (function_decl
    name: (identifier) @function.method))

(variable_definition
  [
    (const_list
      .
      (variable_decl
        variable: (identifier) @function)
      .)
    (var_list
      .
      (variable_decl
        variable: (identifier) @function)
      .)
  ]
  (function_literal))

(class_decl
  name: (identifier) @type)

(variable_definition
  [
    (const_list
      .
      (variable_decl
        variable: (identifier) @type)
      .)
    (var_list
      .
      (variable_decl
        variable: (identifier) @type)
      .)
  ]
  (class_literal))

(extends_decl
  [
    (identifier) @type
    (refinement
      property: (property_identifier) @type)
  ])

(import
  path: (identifier) @namespace)

(import
  module: (identifier) @namespace)

(import
  symbol: (identifier) @variable)

"_" @variable.builtin

[
  (super)
  (this)
] @variable.builtin

; Words
"import" @keyword.control.import

[
  "class"
  "const"
  "var"
] @keyword.storage.type

[
  "extends"
  "public"
] @keyword.storage.modifier

[
  "constructor"
  "fun"
] @keyword.function

[
  "case"
  "default"
  "else"
  "if"
  "switch"
  (fallthrough_statement)
] @keyword.control.conditional

[
  "for"
  "loop"
  "repeat"
  "while"
  (break_statement)
  (continue_statement)
] @keyword.control.repeat

(for_statement
  "in" @keyword.control.repeat)

[
  "return"
  "yield"
] @keyword.control.return

[
  "assert"
  "catch"
  "defer"
  "throw"
  "try"
] @keyword.control.exception

[
  "do"
  "with"
] @keyword.control

(comparison_operator
  [
    "in"
    "instanceof"
    "propertyof"
  ] @keyword.operator)

(unary_operator
  [
    "delete"
    "typeof"
  ] @keyword.operator)

; Values
[
  (false)
  (true)
] @constant.builtin.boolean

[
  (line)
  (void)
] @constant.builtin

(number) @constant.numeric.integer

(float_number) @constant.numeric.float

[
  (raw_string_literal)
  (string_literal)
] @string

(escape_sequence) @constant.character.escape

(interpolation) @none

; Signs
[
  "!"
  "!="
  "%"
  "%="
  "&"
  "&&"
  "&="
  "*"
  "*="
  "+"
  "++"
  "++="
  "+="
  "-"
  "-="
  "->"
  "..."
  "/"
  "/="
  "<"
  "<<"
  "<<="
  "<="
  "="
  "=="
  "=>"
  ">"
  ">="
  ">>"
  ">>="
  ">>>"
  ">>>="
  "?"
  "^"
  "^="
  "|"
  "|="
  "||"
  "~"
] @operator

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

(conditional_expression
  ":" @operator)

(import
  "/" @punctuation.delimiter)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(interpolation
  [
    "\\("
    ")"
  ] @punctuation.special)

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))

(hash_bang) @keyword.directive
