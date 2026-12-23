; From Helix (MPL-2.0).

[
  (clause_term)
  (curly_bracketed_notation)
  (directive_term)
  (functional_notation)
  (list_notation)
] @indent

; (   a
; ->  b
; ;   c
; )
(_
  (open) @anchor
  (close)) @indent

[
  (close)
  (close_curly)
  (close_list)
  (semicolon)
] @outdent

((binary_operator) @outdent
  (#any-of? @outdent "*->" "->"))

(ERROR
  (binary_operator) @indent @extend)

((comment) @opaque
  (#match? @opaque "^/[*]"))
