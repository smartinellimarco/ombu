; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Types
(named_type
  (name) @type)

(enum_type_definition
  (name) @type)

(enum_type_extension
  (name) @type)

(input_object_type_definition
  (name) @type)

(input_object_type_extension
  (name) @type)

(interface_type_definition
  (name) @type)

(interface_type_extension
  (name) @type)

(object_type_definition
  (name) @type)

(object_type_extension
  (name) @type)

(scalar_type_definition
  (name) @type)

(scalar_type_extension
  (name) @type)

(union_type_definition
  (name) @type)

(union_type_extension
  (name) @type)

((named_type
  (name) @type.builtin)
  (#any-of? @type.builtin "Boolean" "Float" "ID" "Int" "String"))

(enum_value
  (name) @type.enum.variant)

; Fields
(field
  (name) @variable.other.member)

(alias
  (name) @variable.other.member)

(field_definition
  (name) @variable.other.member)

(object_field
  (name) @variable.other.member)

(input_fields_definition
  (input_value_definition
    (name) @variable.other.member))

; Parameters and variables
(arguments_definition
  (input_value_definition
    (name) @variable.parameter))

(argument
  (name) @variable.parameter)

(variable) @variable

(variable_definition
  (variable) @variable.parameter)

; Operations and fragments
(operation_definition
  (name) @function)

(fragment_name
  (name) @function)

(directive
  "@" @attribute)

(directive
  (name) @attribute)

(directive_definition
  "@" @attribute)

(directive_definition
  (name) @attribute)

(directive_location) @constant

; Literals
(string_value) @string

(description
  (string_value) @comment.block.documentation)

(escape_sequence) @constant.character.escape

(int_value) @constant.numeric.integer

(float_value) @constant.numeric.float

(boolean_value) @constant.builtin.boolean

(null_value) @constant.builtin

(comment) @comment.line

; Keywords
[
  "extend"
  "on"
  "repeatable"
  "schema"
] @keyword

[
  "fragment"
  "mutation"
  "query"
  "subscription"
  (operation_type)
] @keyword.function

[
  "directive"
  "enum"
  "implements"
  "input"
  "interface"
  "scalar"
  "type"
  "union"
] @keyword.storage.type

; Signs
[
  "!"
  "&"
  "..."
  "="
  "|"
] @operator

[
  ":"
  (comma)
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
