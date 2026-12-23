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

[
  (comment)
  (multiline_assignment)
] @opaque
