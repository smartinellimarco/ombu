; From Helix (MPL-2.0).

; Names
(identifier_or_member_expression) @type

(identifier_or_member_expression
  (member_expression
    base: (identifier) @namespace))

(builtin_type) @type.builtin

[
  (using_statement
    module: (_) @namespace)
  (namespace_statement
    name: (_) @namespace)
]

[
  (alias_statement
    name: (identifier) @type)
  (enum_statement
    name: (identifier) @type)
  (interface_statement
    name: (identifier) @type)
  (model_statement
    name: (identifier) @type)
  (scalar_statement
    name: (identifier) @type)
  (union_statement
    name: (identifier) @type)
]

(template_parameter
  name: (identifier) @type.parameter)

(named_template_argument
  name: (identifier) @type.parameter)

(const_statement
  name: (identifier) @constant)

[
  (enum_member
    name: (_) @type.enum.variant)
  (union_variant
    name: (_) @type.enum.variant)
]

(model_property
  name: (_) @variable.other.member)

(object_member
  key: (_) @variable.other.member)

(operation_arguments
  (model_property
    name: (_) @variable.parameter))

(function_parameter
  name: (identifier) @variable.parameter)

[
  (function_declaration_statement
    name: (identifier) @function)
  (interface_member
    name: (identifier) @function.method)
  (operation_statement
    name: (identifier) @function)
]

; Attributes
(decorator
  "@" @attribute
  name: (_) @attribute)

(augment_decorator_statement
  "@@" @attribute
  name: (_) @attribute)

(decorator_declaration_statement
  name: (identifier) @attribute)

(directive
  "#" @keyword.directive
  name: (_) @keyword.directive)

; Keywords
[
  "alias"
  "const"
  "enum"
  "interface"
  "model"
  "namespace"
  "scalar"
  "union"
] @keyword.storage.type

[
  "dec"
  "fn"
  "op"
] @keyword.function

[
  (decorator_modifiers)
  (function_modifiers)
] @keyword.storage.modifier

[
  "import"
  "using"
] @keyword.control.import

[
  "extends"
  "is"
] @keyword

[
  "typeof"
  "valueof"
] @keyword.operator

; Signs
[
  "&"
  "..."
  "="
  "?"
  "|"
] @operator

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

[
  "#["
  "#{"
  "("
  ")"
  "<"
  ">"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

; Literals
[
  (quoted_string_literal)
  (triple_quoted_string_literal)
] @string

(import_statement
  (quoted_string_literal) @string.special.path)

(escape_sequence) @constant.character.escape

(boolean_literal) @constant.builtin.boolean

[
  (binary_integer_literal)
  (decimal_literal)
  (hex_integer_literal)
] @constant.numeric.integer

((decimal_literal) @constant.numeric.float
  (#match? @constant.numeric.float "[.eE]"))

(single_line_comment) @comment.line

(multi_line_comment) @comment.block

((multi_line_comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/\\*\\*[^*]"))
