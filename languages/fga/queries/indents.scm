; From Helix (MPL-2.0).

[
  (contents)
  (relations)
  (type_declaration)
] @indent @extend

(ERROR
  [
    "relations"
    "type"
  ] @indent @extend)

(model) @indent @extend

(source_file
  (model) @anchor
  .
  (comment)*
  .
  (schema) @indent @extend)

[
  (braced_condition)
  (bracket_condition)
  (condition_body)
  (condition_declaration)
  (direct_relationship)
  (parenthesized_condition)
  (parenthesized_relation)
] @indent

[
  ")"
  "]"
  "}"
] @outdent
