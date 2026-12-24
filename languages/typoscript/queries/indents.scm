[
  (block)
  (conditional)
] @indent

"}" @outdent

; [else] and [end]
[
  (conditional
    "[" @outdent)
  (else_clause
    "[" @outdent)
]

; What is left open
[
  (condition)
  (else_clause)
] @extend

[
  (comment)
  (multiline_assignment)
] @opaque
