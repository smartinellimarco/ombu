; From Helix (MPL-2.0).

(identifier) @variable

(type_identifier) @type

[
  (aliased_type
    (identifier) @type)
  (import_single
    type: (identifier) @type)
  (type_list_item
    (identifier) @type)
]

(enum_declaration
  name: (type_identifier) @type.enum)

; Fields
[
  (boolean_field
    name: (identifier) @variable.other.member)
  (datetime_field
    name: (identifier) @variable.other.member)
  (double_field
    name: (identifier) @variable.other.member)
  (integer_field
    name: (identifier) @variable.other.member)
  (long_field
    name: (identifier) @variable.other.member)
  (object_field
    name: (identifier) @variable.other.member)
  (relationship_field
    name: (identifier) @variable.other.member)
  (string_field
    name: (identifier) @variable.other.member)
]

(enum_property
  name: (identifier) @type.enum.variant)

(identified_by
  field: (identifier) @variable.other.member)

(decorator
  "@" @attribute)

(decorator
  name: (identifier) @attribute)

[
  (import_path)
  (namespace_path)
] @namespace

; Keywords
[
  "asset"
  "concept"
  "enum"
  "event"
  "map"
  "participant"
  "scalar"
  "transaction"
] @keyword.storage.type

[
  "abstract"
  "optional"
] @keyword.storage.modifier

[
  "as"
  "from"
  "import"
  "namespace"
] @keyword.control.import

[
  "by"
  "extends"
  "identified"
  (identified)
] @keyword

[
  "concerto"
  "version"
] @keyword.directive

[
  "default"
  "length"
  "range"
  "regex"
] @keyword

[
  "Boolean"
  "DateTime"
  "Double"
  "Integer"
  "Long"
  "String"
  (primitive_type)
] @type.builtin

; Literals
(string_literal) @string

(concerto_version
  (string_literal) @string.special)

(escape_sequence) @constant.character.escape

(uri) @string.special.url

(regex_literal) @string.regexp

(signed_integer) @constant.numeric.integer

[
  (signed_number)
  (signed_real)
] @constant.numeric

(boolean_literal) @constant.builtin.boolean

; Signs
"o" @punctuation.special

[
  "*"
  "-->"
  "="
] @operator

[
  ","
  "."
  ".{"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  (array_indicator)
] @punctuation.bracket

(import_types
  [
    ".{"
    "}"
  ] @punctuation.bracket)

(line_comment) @comment.line

(block_comment) @comment.block
