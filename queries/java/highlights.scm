; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

(underscore_pattern) @variable.builtin

; Types

(type_identifier) @type

((type_identifier) @type.builtin
  (#eq? @type.builtin "var"))

[
  (boolean_type)
  (floating_point_type)
  (integral_type)
  (void_type)
] @type.builtin

(annotation_type_declaration
  name: (identifier) @type)

(class_declaration
  name: (identifier) @type)

(enum_declaration
  name: (identifier) @type)

(interface_declaration
  name: (identifier) @type)

(record_declaration
  name: (identifier) @type)

(type_parameter
  (type_identifier) @type.parameter)

(record_pattern
  .
  (identifier) @type)

; Without its import read, a name with a capital is a class
((field_access
  object: (identifier) @type)
  (#match? @type "^[A-Z]"))

((method_invocation
  object: (identifier) @type)
  (#match? @type "^[A-Z]"))

((method_reference
  .
  (identifier) @type)
  (#match? @type "^[A-Z]"))

(wildcard
  "?" @type.builtin)

; Packages and modules

(scoped_identifier
  (identifier) @namespace)

(package_declaration
  (identifier) @namespace)

(module_declaration
  name: (identifier) @namespace)

((scoped_identifier
  (identifier) @type)
  (#match? @type "^[A-Z]"))

(requires_modifier) @keyword.storage.modifier

; Members and parameters

(field_declaration
  declarator: (variable_declarator
    name: (identifier) @variable.other.member))

(field_access
  field: (identifier) @variable.other.member)

(element_value_pair
  key: (identifier) @variable.other.member)

(formal_parameter
  name: (identifier) @variable.parameter)

(spread_parameter
  (variable_declarator
    name: (identifier) @variable.parameter))

(catch_formal_parameter
  name: (identifier) @variable.parameter)

(inferred_parameters
  (identifier) @variable.parameter)

(lambda_expression
  parameters: (identifier) @variable.parameter)

((identifier) @constant
  (#match? @constant "^_*[A-Z][A-Z0-9_]+$"))

(enum_constant
  name: (identifier) @type.enum.variant)

(switch_label
  (identifier) @type.enum.variant)

; Functions

(method_declaration
  name: (identifier) @function.method)

(annotation_type_element_declaration
  name: (identifier) @function.method)

(method_invocation
  name: (identifier) @function.method)

(method_reference
  "::"
  (identifier) @function.method)

(constructor_declaration
  name: (identifier) @constructor)

(compact_constructor_declaration
  name: (identifier) @constructor)

(object_creation_expression
  type: [
    (type_identifier) @constructor
    (generic_type
      (type_identifier) @constructor)
    (scoped_type_identifier
      (type_identifier) @constructor
      .)
  ])

(annotation
  "@" @attribute
  name: [
    (identifier) @attribute
    (scoped_identifier
      name: (identifier) @attribute)
  ])

(marker_annotation
  "@" @attribute
  name: [
    (identifier) @attribute
    (scoped_identifier
      name: (identifier) @attribute)
  ])

(labeled_statement
  .
  (identifier) @label)

(break_statement
  (identifier) @label)

(continue_statement
  (identifier) @label)

[
  (super)
  (this)
] @variable.builtin

; Literals

(string_literal) @string

(string_interpolation) @none

(escape_sequence) @constant.character.escape

(character_literal) @constant.character

[
  (binary_integer_literal)
  (decimal_integer_literal)
  (hex_integer_literal)
  (octal_integer_literal)
] @constant.numeric.integer

[
  (decimal_floating_point_literal)
  (hex_floating_point_literal)
] @constant.numeric.float

[
  (false)
  (true)
] @constant.builtin.boolean

(null_literal) @constant.builtin

(line_comment) @comment.line

((line_comment) @comment.line.documentation
  (#match? @comment.line.documentation "^///"))

(block_comment) @comment.block

((block_comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/\\*\\*[^*/]"))

; Keywords

[
  "assert"
  "default"
  "extends"
  "implements"
  "permits"
  "synchronized"
  "to"
  "with"
] @keyword

[
  "instanceof"
  "new"
] @keyword.operator

[
  "@interface"
  "class"
  "enum"
  "interface"
  "module"
  "package"
  "record"
] @keyword.storage.type

[
  "abstract"
  "final"
  "native"
  "non-sealed"
  "open"
  "private"
  "protected"
  "public"
  "sealed"
  "static"
  "strictfp"
  "transient"
  "volatile"
] @keyword.storage.modifier

(modifiers
  "synchronized" @keyword.storage.modifier)

[
  "return"
  "yield"
] @keyword.control.return

[
  "case"
  "else"
  "if"
  "switch"
  "when"
] @keyword.control.conditional

(switch_label
  "default" @keyword.control.conditional)

[
  "break"
  "continue"
  "do"
  "for"
  "while"
] @keyword.control.repeat

[
  "catch"
  "finally"
  "throw"
  "throws"
  "try"
] @keyword.control.exception

[
  "exports"
  "import"
  "opens"
  "provides"
  "requires"
  "uses"
] @keyword.control.import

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
  "+="
  "-"
  "--"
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
  (asterisk)
] @operator

[
  ","
  "."
  ":"
  "::"
  ";"
] @punctuation.delimiter

(ternary_expression
  ":" @operator)

(enhanced_for_statement
  ":" @keyword.control.repeat)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(type_arguments
  [
    "<"
    ">"
  ] @punctuation.bracket)

(type_parameters
  [
    "<"
    ">"
  ] @punctuation.bracket)

(string_interpolation
  [
    "\\{"
    "}"
  ] @punctuation.special)
