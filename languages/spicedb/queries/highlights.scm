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

(partial_reference
  name: (identifier) @type)

(permission_type_annotation
  (identifier) @type)

(use_flag
  name: (identifier) @constant)

(string_literal) @string

[
  "caveat"
  "definition"
  "partial"
  "permission"
  "relation"
] @keyword.storage.type

[
  "import"
  "use"
] @keyword.control.import

[
  "and"
  "expiration"
  "with"
] @keyword.operator

[
  "all"
  "any"
] @function.builtin

[
  "nil"
  "self"
] @constant.builtin

(wildcard_type
  "*" @constant.builtin)

[
  "#"
  "&"
  "+"
  "-"
  "->"
  "..."
  "="
  "|"
] @operator

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

(parameter_type_identifier
  [
    "<"
    ">"
  ] @punctuation.bracket)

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
