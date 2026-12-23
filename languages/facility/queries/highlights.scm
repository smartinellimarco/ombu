(type_identifier) @type

[
  (data
    name: (identifier) @type)
  (enum
    name: (identifier) @type)
  (errors
    name: (identifier) @type)
  (extern
    name: (identifier) @type)
  (service
    name: (identifier) @type)
]

(primitive_type) @type.builtin

(generic_type
  name: _ @type.builtin)

(method
  name: (identifier) @function.method)

(field
  name: (identifier) @variable.other.member)

(value
  name: (identifier) @type.enum.variant)

(attribute
  name: (identifier) @attribute)

(argument
  name: (identifier) @variable.parameter)

(word) @string

(string) @string

(escape_sequence) @constant.character.escape

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "\\."))

[
  "data"
  "enum"
  "errors"
  "service"
] @keyword.storage.type

"extern" @keyword.storage.modifier

[
  "event"
  "method"
] @keyword.function

"!" @operator

[
  ","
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

(doc_comment) @comment.line.documentation
