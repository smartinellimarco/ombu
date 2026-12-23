; From Helix (MPL-2.0).

(identifier) @variable

; Names of what the schema has
[
  (module
    name: (_) @namespace)
  (extension
    name: (_) @namespace)
]

[
  (object_type
    name: (_) @type)
  (scalar_type_def
    name: (_) @type)
  (alias
    name: (_) @type)
  (type
    (identifier) @type)
]

[
  (function
    name: (_) @function)
  (constraint
    name: (_) @function)
  (fncall
    name: (_) @function)
  (trigger
    name: (_) @function)
  (access_policy
    name: (_) @function)
]

[
  (property
    name: (_) @variable.other.member)
  (abstract_link
    name: (_) @variable.other.member)
  (computed
    name: (_) @variable.other.member)
  (annotation
    name: (_) @attribute)
]

(expression
  "."
  .
  (identifier) @variable.other.member)

(enum
  (identifier) @type.enum.variant)

(global_def
  name: (_) @variable)

(argspec
  .
  (identifier) @variable.parameter)

; Literals
[
  (raw_string)
  (string)
  (string_fragment)
] @string

; What is between parentheses comes in pieces of text
((edgeql_fragment) @string
  (#match? @string "^['\"]"))

((edgeql_fragment) @variable
  (#match? @variable "^[a-zA-Z_]\w*$"))

((edgeql_fragment) @constant.numeric
  (#match? @constant.numeric "^\d+([.]\d+)?$"))

((edgeql_fragment) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "true"))

((argspec
  .
  (expression
    (edgeql_fragment) @variable.parameter))
  (#match? @variable.parameter "^[a-zA-Z_]"))

(escape_sequence) @constant.character.escape

(number) @constant.numeric

[
  (false)
  (true)
] @constant.builtin.boolean

[
  (null)
  "empty"
] @constant.builtin

; Keywords
[
  "alias"
  "annotation"
  "constraint"
  "enum"
  "extension"
  "global"
  "index"
  "link"
  "module"
  "policy"
  "property"
  "scalar"
  "trigger"
  "tuple"
  "type"
] @keyword.storage.type

"function" @keyword.function

[
  (modifier)
  "abstract"
  "access"
  "delegated"
  "inheritable"
  "overloaded"
  "required"
] @keyword.storage.modifier

[
  (access_policy_action)
  (on_target_delete)
  "after"
  "all"
  "allow"
  "before"
  "delete"
  "deny"
  "do"
  "each"
  "except"
  "extending"
  "for"
  "insert"
  "on"
  "rewrite"
  "select"
  "set"
  "update"
  "using"
  "write"
] @keyword

"is" @keyword.operator

[
  "anytype"
  "array"
  "bigint"
  "bool"
  "bytes"
  "datetime"
  "decimal"
  "duration"
  "float32"
  "float64"
  "int16"
  "int32"
  "int64"
  "json"
  "sequence"
  "str"
  "uuid"
  "cal::local_date"
  "cal::local_datetime"
  "cal::local_time"
  "cal::relative_duration"
] @type.builtin

; Signs
[
  "!="
  "%"
  "*"
  "+"
  "-"
  "->"
  "/"
  ":="
  "<"
  "<="
  "="
  ">"
  ">="
  "^"
  "||"
] @operator

[
  ","
  "."
  ":"
  "::"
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
