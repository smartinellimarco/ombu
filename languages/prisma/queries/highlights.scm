; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (identifier)
  (variable)
] @variable

; Types
(column_type
  (identifier) @type)

((column_type
  (identifier) @type.builtin)
  (#any-of? @type.builtin "BigInt" "Boolean" "Bytes" "DateTime" "Decimal" "Float" "Int" "Json" "String"))

(maybe) @operator

(column_type
  (array) @punctuation.bracket)

(model_declaration
  (identifier) @type)

(view_declaration
  (identifier) @type)

(enum_declaration
  (identifier) @type)

(type_declaration
  (identifier) @type)

(datasource_declaration
  (identifier) @namespace)

(generator_declaration
  (identifier) @namespace)

(enumeral
  (identifier) @type.enum.variant)

; Fields and named arguments
(column_declaration
  .
  (identifier) @variable.other.member)

(assignment_expression
  .
  (variable) @variable.other.member)

(arguments
  (type_expression
    .
    (identifier) @variable.parameter))

(arguments
  (type_expression
    .
    (identifier) @_name
    .
    (array
      (identifier) @variable.other.member))
  (#any-of? @_name "fields" "references"))

(block_attribute_declaration
  (call_expression
    (arguments
      (array
        (identifier) @variable.other.member))))

(arguments
  (type_expression
    (identifier)
    (identifier) @constant.builtin))

; Attributes and functions

(call_expression
  .
  (identifier) @function.builtin)
(attribute
  [
    "@"
    (identifier)
  ] @attribute)

(attribute
  (call_expression
    .
    (identifier) @attribute))

(attribute
  (call_expression
    .
    (member_expression
      [
        (identifier)
        (property_identifier)
      ] @attribute)))

(attribute
  (member_expression
    [
      (identifier)
      (property_identifier)
    ] @attribute))

(block_attribute_declaration
  [
    "@@"
    (identifier)
  ] @attribute)

(block_attribute_declaration
  (call_expression
    .
    (identifier) @attribute))

; Literals
(string) @string

(number) @constant.numeric

[
  (false)
  (true)
] @constant.builtin.boolean

(null) @constant.builtin

; The grammar calls // a developer's comment, and what is documentation, ///, a comment
(developer_comment) @comment.line

(comment) @comment.line.documentation

[
  "datasource"
  "enum"
  "generator"
  "model"
  "type"
  "view"
] @keyword.storage.type

; Signs
[
  "="
  (maybe)
] @operator

[
  ","
  "."
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
