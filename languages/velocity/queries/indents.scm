[
  (arguments)
  (block_macro_call
    body: (block))
  (define_directive
    body: (block))
  (foreach_directive
    body: (block))
  (if_directive
    consequence: (block))
  (list)
  (macro_directive
    body: (block))
  (map)
  (parenthesized_expression)
  (set_directive)
] @indent

[
  (elseif_clause)
  (else_clause)
  "#end"
  ")"
  "]"
  "}"
] @outdent

[
  (block_comment)
  (raw_text)
] @opaque
