; From Helix (MPL-2.0).

; Names
(identifier) @variable

(attribute_decl
  attribute_name: (identifier) @attribute)

(namespace_decl
  namespace_ident: (full_ident
    (identifier) @namespace))

[
  (type_decl
    table_or_struct_name: (identifier) @type)
  (enum_decl
    enum_name: (identifier) @type)
  (union_decl
    union_name: (identifier) @type)
  (root_decl
    root_type_ident: (identifier) @type)
  (rpc_decl
    rpc_name: (identifier) @type)
]

(type) @type.builtin

(type
  (full_ident
    (identifier) @type
    .))

(type
  (full_ident
    (identifier) @namespace
    .
    (identifier)))

(enum_val_decl
  enum_key: (identifier) @type.enum.variant)

(single_value
  (full_ident
    (identifier) @type.enum.variant
    .))

(union_decl
  field_without_type: (full_ident) @type.enum.variant)

(field_decl
  field_key: (identifier) @variable.other.member)

(field_and_value
  field_key: (identifier) @variable.other.member)

(metadata
  (field_and_value
    field_key: (identifier) @attribute))

(rpc_method
  rpc_method_name: (identifier) @function.method
  rpc_parameter: (identifier) @type
  rpc_return_type: (identifier) @type)

; Keywords
[
  "enum"
  "namespace"
  "rpc_service"
  "struct"
  "table"
  "union"
] @keyword.storage.type

[
  "attribute"
  "file_extension"
  "file_identifier"
  "root_type"
] @keyword.directive

"include" @keyword.control.import

; Literals
(string_constant) @string

(include
  include_name: (string_constant) @string.special.path)

(escape_sequence) @constant.character.escape

(int_constant) @constant.numeric.integer

(float_constant) @constant.numeric.float

[
  (inf_token)
  (nan_token)
] @constant.builtin

[
  (false)
  (true)
] @constant.builtin.boolean

[
  (minus_token)
  (plus_token)
  "="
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

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))

(documentation) @comment.line.documentation
