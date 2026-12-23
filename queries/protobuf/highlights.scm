; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Types
[
  (enum_name)
  (message_name)
  (message_or_enum_type)
  (service_name)
] @type

[
  (key_type)
  (type)
] @type.builtin

(type
  (message_or_enum_type)) @type

(package
  (full_ident
    (identifier) @namespace))

(extend
  (full_ident) @type)

(rpc_name) @function.method

; Fields and options
(field
  (identifier) @variable.other.member)

(map_field
  (identifier) @variable.other.member)

(oneof_field
  (identifier) @variable.other.member)

(oneof
  .
  (identifier) @variable.other.member)

(block_lit
  (identifier) @variable.other.member)

(enum_field
  (identifier) @type.enum.variant)

(option
  (identifier) @attribute)

(option
  (full_ident
    (identifier) @attribute))

(field_option
  (identifier) @attribute)

(field_option
  (full_ident
    (identifier) @attribute))

(enum_value_option
  (identifier) @attribute)

(enum_value_option
  (full_ident
    (identifier) @attribute))

(constant
  (full_ident
    (identifier) @constant))

; Literals
(string) @string

(escape_sequence) @constant.character.escape

(import
  path: (string) @string.special.path)

(reserved_identifier) @variable.other.member

(int_lit) @constant.numeric.integer

(float_lit) @constant.numeric.float

[
  (false)
  (true)
] @constant.builtin.boolean

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/[*][*][^/]"))

; Keywords
[
  "edition"
  "extensions"
  "max"
  "option"
  "reserved"
  "returns"
  "syntax"
  "to"
] @keyword

[
  "enum"
  "extend"
  "group"
  "map"
  "message"
  "oneof"
  "service"
] @keyword.storage.type

[
  "export"
  "local"
  "optional"
  "public"
  "repeated"
  "required"
  "stream"
  "weak"
] @keyword.storage.modifier

"rpc" @keyword.function

[
  "import"
  "package"
] @keyword.control.import

; Signs
[
  "+"
  "-"
  "="
] @operator

[
  ","
  "."
  "/"
  ":"
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "<"
  ">"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
