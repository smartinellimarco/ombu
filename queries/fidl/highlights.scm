; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

; Types
[
  (builtin_complex_type)
  (primitives_type)
] @type.builtin

(layout
  (compound_identifier
    (identifier) @type))

[
  (layout_declaration
    (identifier) @type)
  (type_alias_declaration
    .
    (identifier) @type)
  (resource_declaration
    .
    (identifier) @type)
]

[
  (protocol_declaration
    (identifier) @type)
  (service_declaration
    (identifier) @type)
]

(protocol_compose
  (compound_identifier
    (identifier) @type))

; Members and methods
(member_field
  .
  (identifier) @variable.other.member)

(value_layout_member
  (identifier) @type.enum.variant)

[
  (protocol_event
    (identifier) @function.method)
  (protocol_method
    (identifier) @function.method)
]

; Constants, and what limits a type
[
  (const_declaration
    (identifier) @constant)
  (constant_allows_bit_ops
    (compound_identifier
      (identifier) @constant))
  (constant
    (compound_identifier
      (identifier) @constant))
]

((type_constraint
  (constant_allows_bit_ops
    (compound_identifier
      (identifier) @type)))
  (#match? @type "^[A-Z][A-Za-z0-9]*[a-z]"))

((type_constraint
  (constant_allows_bit_ops
    (compound_identifier
      (identifier) @keyword.storage.modifier)))
  (#eq? @keyword.storage.modifier "optional"))

; Libraries
(library
  (compound_identifier
    (identifier) @namespace))

[
  (using
    (compound_identifier
      (identifier) @namespace))
  (using
    "as"
    (identifier) @namespace)
]

(attribute
  "@" @attribute
  (identifier) @attribute)

; Literals
(string_literal) @string

(escape_sequence) @constant.character.escape

(numeric_literal) @constant.numeric.integer

((numeric_literal) @constant.numeric.float
  (#match? @constant.numeric.float "^-?[0-9]*[.]"))

[
  (false)
  (true)
] @constant.builtin.boolean

; Keywords
[
  "alias"
  "const"
  "protocol"
  "resource_definition"
  "service"
  "type"
  (layout_kind)
] @keyword.storage.type

[
  (declaration_modifiers)
  (protocol_attribute)
  "reserved"
] @keyword.storage.modifier

[
  "compose"
  "error"
  "properties"
] @keyword

[
  "as"
  "library"
  "using"
] @keyword.control.import

; Signs
[
  "&"
  "->"
  "="
  "|"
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
  "<"
  ">"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^///"))
