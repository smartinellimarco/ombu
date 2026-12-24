; From Helix (MPL-2.0).

; Names
(identifier) @variable

(select_expression
  member: (identifier) @variable.other.member)

(field_initializer
  key: (identifier) @variable.other.member)

(struct_expression
  type: (identifier) @type)

(struct_expression
  type: (select_expression
    member: (identifier) @type))

(struct_expression
  type: (select_expression
    operand: (identifier) @namespace))

((identifier) @type.builtin
  (#any-of? @type.builtin "bool"
    "bytes" "double" "duration" "dyn" "int" "list" "map" "null_type" "string" "timestamp" "type" "uint"))

(call_expression
  function: (identifier) @function)

(member_call_expression
  function: (identifier) @function.method)

((call_expression
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin "bool"
    "bytes" "double" "duration" "dyn" "has" "int" "matches" "size" "string" "timestamp" "type" "uint"))

((member_call_expression
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin "all" "exists" "exists_one" "filter" "map"))

; Literals
[
  (bytes_literal)
  (string_literal)
] @string

(escape_sequence) @constant.character.escape

(reserved_keyword) @variable

(select_expression
  member: (reserved_keyword) @variable.other.member)

(field_initializer
  key: (reserved_keyword) @variable.other.member)

(member_call_expression
  function: (reserved_keyword) @function.method)

; .google.protobuf.Timestamp
(absolute_expression
  name: (identifier) @namespace)

(absolute_expression
  name: (identifier) @function
  arguments: (_))

(int_literal) @constant.numeric.integer

(uint_literal) @constant.numeric.integer

(float_literal) @constant.numeric.float

[
  (false)
  (true)
] @constant.builtin.boolean

(null) @constant.builtin

; Signs
[
  "!"
  "!="
  "%"
  "&&"
  "*"
  "+"
  "-"
  "/"
  "<"
  "<="
  "=="
  ">"
  ">="
  "||"
  ".?"
  "[?"
] @operator

[
  (field_initializer
    "?" @operator)
  (map_entry
    "?" @operator)
]

(conditional_expression
  [
    ":"
    "?"
  ] @operator)

(binary_expression
  "in" @keyword.operator)

[
  ","
  "."
] @punctuation.delimiter

[
  (field_initializer
    ":" @punctuation.delimiter)
  (map_entry
    ":" @punctuation.delimiter)
]

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line
