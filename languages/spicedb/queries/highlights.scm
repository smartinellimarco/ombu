; From Helix (MPL-2.0).

(type_identifier) @type

(cel_type_identifier) @type.builtin

(cel_variable_identifier) @variable.parameter

(field_identifier) @variable.other.member

[
  (func_identifier)
  (method_identifier)
] @function

(relation
  name: (field_identifier) @variable.other.member)

[
  "caveat"
  "definition"
  "permission"
  "relation"
] @keyword.storage.type

"with" @keyword.operator

"nil" @constant.builtin

(wildcard_type
  "*" @constant.builtin)

[
  "#"
  "&"
  "+"
  "-"
  "->"
  "="
  "|"
] @operator

[
  ","
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/\\*\\*"))
