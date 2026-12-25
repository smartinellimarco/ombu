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
] @outdent

; What is left open
((_
  "#end" @_nothing) @indent
  (#eq? @_nothing ""))

(ERROR
  [
    "#define"
    "#foreach"
    "#if"
    "#macro"
  ] @opener) @indent @extend

[
  (block_comment)
  (raw_text)
] @opaque
