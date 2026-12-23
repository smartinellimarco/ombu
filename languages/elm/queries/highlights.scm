; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(lower_case_identifier) @variable

; Modules and types
(module_declaration
  (upper_case_qid
    (upper_case_identifier) @namespace))

(import_clause
  (upper_case_qid
    (upper_case_identifier) @namespace))

(as_clause
  name: (upper_case_identifier) @namespace)

(value_qid
  (upper_case_identifier) @namespace)

(upper_case_qid
  (upper_case_identifier) @namespace
  (dot))

(type_ref
  (upper_case_qid
    (upper_case_identifier) @type
    .))

((type_ref
  (upper_case_qid
    (upper_case_identifier) @type.builtin
    .))
  (#any-of? @type.builtin "Bool"
    "Char" "Cmd" "Float" "Int" "List" "Maybe" "Never" "Order" "Result" "String" "Sub"))

(type_declaration
  name: (upper_case_identifier) @type)

(type_alias_declaration
  name: (upper_case_identifier) @type)

(exposed_type
  (upper_case_identifier) @type)

[
  (type_variable
    (lower_case_identifier) @type.parameter)
  (lower_type_name
    (lower_case_identifier) @type.parameter)
]

(union_variant
  name: (upper_case_identifier) @type.enum.variant)

(union_pattern
  constructor: (upper_case_qid
    (upper_case_identifier) @type.enum.variant
    .))

(nullary_constructor_argument_pattern
  (upper_case_qid
    (upper_case_identifier) @type.enum.variant
    .))

(value_expr
  name: (upper_case_qid
    (upper_case_identifier) @type.enum.variant
    .))

((upper_case_qid
  .
  (upper_case_identifier) @constant.builtin.boolean
  .)
  (#any-of? @constant.builtin.boolean "False" "True"))

; Members and parameters
(field
  name: (lower_case_identifier) @variable.other.member)

(field_type
  name: (lower_case_identifier) @variable.other.member)

(field_access_expr
  (dot)
  (lower_case_identifier) @variable.other.member)

(field_accessor_function_expr
  (dot) @variable.other.member
  (lower_case_identifier) @variable.other.member)

(function_declaration_left
  (lower_pattern
    (lower_case_identifier) @variable.parameter))

(function_declaration_left
  (record_pattern
    (lower_pattern
      (lower_case_identifier) @variable.parameter)))

(anonymous_function_expr
  param: (pattern
    (lower_pattern
      (lower_case_identifier) @variable.parameter)))

(underscore) @variable.builtin

; Functions
(value_declaration
  functionDeclarationLeft: (function_declaration_left
    .
    (lower_case_identifier) @function
    pattern: (_)))

(value_declaration
  functionDeclarationLeft: (function_declaration_left
    .
    (lower_case_identifier) @function)
  body: (anonymous_function_expr))

(type_annotation
  name: (lower_case_identifier) @function
  typeExpression: (type_expression
    (arrow)))

(port_annotation
  name: (lower_case_identifier) @function)

(function_call_expr
  target: (value_expr
    name: (value_qid
      (lower_case_identifier) @function
      .)))

(bin_op_expr
  (operator
    (operator_identifier) @_operator)
  .
  part: (value_expr
    name: (value_qid
      (lower_case_identifier) @function
      .))
  (#any-of? @_operator "|>" ">>" "<<"))

(bin_op_expr
  part: (value_expr
    name: (value_qid
      (lower_case_identifier) @function
      .))
  .
  (operator
    (operator_identifier) @_operator)
  (#any-of? @_operator "<|" ">>" "<<"))

(exposed_value
  (lower_case_identifier) @function)

; Literals
[
  (open_quote)
  (close_quote)
  (regular_string_part)
] @string

[
  (close_char)
  (open_char)
] @constant.character

(char_constant_expr
  (regular_string_part) @constant.character)

(string_escape) @constant.character.escape

(number_literal) @constant.numeric

(unit_expr) @constant.builtin

(line_comment) @comment.line

(block_comment) @comment.block

((block_comment) @comment.block.documentation
  (#match? @comment.block.documentation "^[{]-[|]"))

[
  "[glsl|"
  "|]"
] @punctuation.special

; Keywords
[
  "in"
  "let"
  (as)
  (effect)
  (infix)
] @keyword

[
  (alias)
  (module)
  (port)
  (type)
] @keyword.storage.type

(module_declaration
  (where) @keyword)

[
  "else"
  "if"
  "then"
  (case)
  (of)
] @keyword.control.conditional

[
  (exposing)
  (import)
] @keyword.control.import

; Signs
[
  "::"
  "|"
  (arrow)
  (backslash)
  (colon)
  (double_dot)
  (eq)
  (operator_identifier)
] @operator

[
  ","
  (dot)
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
