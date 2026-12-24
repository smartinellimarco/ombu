[
  (case_expression)
  (datatype)
  (function_clause)
  (if_expression)
  (let_expression)
  (local_declaration)
  (match)
  (object)
  (object_pattern)
  (parenthesized_expression)
  (record)
  (record_pattern)
  (record_type)
  (tuple)
  (tuple_pattern)
  (value_declaration)
] @indent

[
  ")"
  "]"
  "end"
  "in"
  "}"
] @outdent

; What is left open
(ERROR
  [
    "fun"
    "let"
  ] @opener) @indent @extend

(ERROR
  [
    "="
    "=>"
  ] @indent @extend)

[
  (comment)
  (layout)
  (layout_comment)
] @opaque
