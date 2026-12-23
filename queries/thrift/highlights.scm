; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

; Types
(typedef_identifier) @type

[
  (type
    type: (identifier) @type)
  (type
    (identifier) @type)
  (definition_type
    type: (identifier) @type)
]

(type
  type: (identifier) @namespace
  "."
  (identifier) @type)

[
  (primitive)
  "list"
  "map"
  "set"
  "sink"
  "stream"
  "void"
] @type.builtin

[
  (exception_definition
    "exception"
    (identifier) @type)
  (interaction_definition
    "interaction"
    (identifier) @type)
  (senum_definition
    type: (identifier) @type)
  (service_definition
    "service"
    (identifier) @type)
  (struct_definition
    "struct"
    (identifier) @type)
  (union_definition
    "union"
    (identifier) @type)
]

(service_definition
  "extends"
  .
  (identifier) @type)

(service_definition
  "extends"
  (identifier) @namespace
  "."
  (identifier) @type)

(enum_definition
  "{"
  (identifier) @type.enum.variant)

(enum_definition
  type: (identifier) @type.enum)

; Members and parameters
(field
  (identifier) @variable.other.member)

[
  (function_definition
    (parameters
      (parameter
        (identifier) @variable.parameter)))
  (throws
    (parameters
      (parameter
        (identifier) @variable.parameter)))
]

(function_definition
  (identifier) @function.method)

; Constants
(const_definition
  (identifier) @constant)

(literal
  (identifier) @constant)

(literal
  type: (identifier) @type
  "."
  (identifier) @type.enum.variant)

; Namespaces
(namespace_scope) @label

(namespace_declaration
  (namespace) @namespace)

((identifier) @namespace
  (#has-parent? @namespace "namespace"))

(package_declaration
  (string) @namespace)

(namespace_uri
  (string) @string.special.url)

; Annotations
(annotation_definition
  (annotation_identifier
    (identifier) @attribute))

(fb_annotation_definition
  "@" @attribute
  (annotation_identifier
    (identifier) @attribute))

; Literals
(string) @string

(include_statement
  (string) @string.special.path)

(escape_sequence) @constant.character.escape

(number) @constant.numeric.integer

(double) @constant.numeric.float

(boolean) @constant.builtin.boolean

; Keywords
[
  "const"
  "enum"
  "exception"
  "interaction"
  "senum"
  "service"
  "struct"
  "typedef"
  "union"
  "extends"
] @keyword.storage.type

[
  (exception_modifier)
  (field_modifier)
  (function_modifier)
] @keyword.storage.modifier

[
  "cpp_include"
  "include"
  "namespace"
  "package"
  "uri"
] @keyword.control.import

"throws" @keyword.control.exception

; Signs
[
  "&"
  "="
  "*"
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
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/[*][*][^*/]"))
