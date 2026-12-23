; From Helix (MPL-2.0).

; Types and their relations
(type_declaration
  name: (_) @type)

(definition
  relation: (_) @variable.other.member)

(relation_def
  (extended_identifier) @variable)

(indirect_relation
  relation: (_) @variable.other.member
  tupleset: (_) @variable)

(direct_relationship_item
  (extended_identifier) @type)

[
  (all)
  (relation_ref)
] @type

(conditional
  condition: (identifier) @function)

; Conditions
(condition_declaration
  name: (identifier) @function)

(param
  name: (identifier) @variable.parameter)

[
  (container_type_identifier)
  (simple_type_identifier)
] @type.builtin

[
  (condition_body
    (identifier) @variable)
  (parenthesized_condition
    (identifier) @variable)
  (bracket_condition
    (identifier) @variable)
  (braced_condition
    (identifier) @variable)
]

; Literals
(string) @string

(bytes) @string.special

[
  (int)
  (uint)
] @constant.numeric.integer

(float) @constant.numeric.float

(version) @constant.numeric

(quoted_version) @string

(boolean) @constant.builtin.boolean

(null) @constant.builtin

; Keywords
[
  (model)
  "contents"
  "relations"
  "schema"
] @keyword

"module" @keyword.control.import

(module
  name: (_) @namespace)

"type" @keyword.storage.type

"define" @keyword.storage.type

"extend" @keyword.storage.modifier

"condition" @keyword.function

[
  (operator)
  "from"
  "with"
] @keyword.operator

(contents
  (file) @string.special.path)

; Signs
[
  (condition_operator)
  "?"
] @operator

[
  ","
  "."
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  "<"
  ">"
] @punctuation.bracket

(contents
  "-" @markup.list.unnumbered)

(comment) @comment.line
