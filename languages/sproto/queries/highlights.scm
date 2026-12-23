; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

[
  "request"
  "response"
] @keyword

; Types
[
  (nested_type_definition
    name: (identifier) @type)
  (type_definition
    name: (identifier) @type)
]

(type_specifier
  (identifier) @type)

(type_specifier
  [
    "binary"
    "boolean"
    "double"
    "integer"
    "string"
  ] @type.builtin)

; What a request with no answer says
((type_specifier
  (identifier) @constant.builtin)
  (#eq? @constant.builtin "nil"))

(protocol_definition
  name: (identifier) @function)

[
  (field_definition
    name: (identifier) @variable.other.member)
  (map_specifier
    key: (identifier) @variable.other.member)
]

(integer) @constant.numeric.integer

; Signs
"*" @operator

[
  "."
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket
