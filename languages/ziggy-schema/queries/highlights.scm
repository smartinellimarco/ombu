; From nvim-treesitter (Apache-2.0).

(doc_comment) @comment.line.documentation

[
  "struct"
  "union"
] @keyword.storage.type

; The type of the whole document
"$" @variable.builtin

; Types
(identifier) @type

[
  "any"
  "bool"
  "bytes"
  "float"
  "int"
] @type.builtin

; Fields
(struct_field
  key: (_) @variable.other.member)

(union_field
  key: (_) @type.enum.variant)

; Signs
[
  "="
  "?"
] @operator

[
  ","
  ":"
] @punctuation.delimiter

[
  "[]"
  "{"
  "{:}"
  "}"
] @punctuation.bracket
