[
  (list_literal)
  (record_literal)
  (record_type)
  (union_type)
] @indent

[
  ")"
  ">"
  "]"
  "}"
] @outdent

; Lists and records have their commas under what opens them
[
  (list_literal
    "," @outdent)
  (record_literal
    "," @outdent)
  (record_type
    "," @outdent)
  (union_type
    "|" @outdent)
]

; let a =
;       b
((let_binding
  (assign_operator) @_sign
  .
  [
    (block_comment)
    (line_comment)
  ]*
  .
  (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((lambda_expression
  (arrow_operator) @_sign
  expression: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

(single_quote_literal) @opaque

(block_comment) @opaque
