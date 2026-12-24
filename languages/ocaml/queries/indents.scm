; From Helix (MPL-2.0).

[
  (let_binding)
  (type_binding)
  (structure)
  (signature)
  (record_declaration)
  (function_expression)
  (fun_expression)
  (match_case)
  (then_clause)
  (else_clause)
] @indent

; `else if` chains nest else_clause -> if_expression -> else_clause, which would
; double-indent the trailing branch; `try`/`with` and explicit module `end`
; alignment are likewise left to the writer — see tests/indent/ocaml.ml.
[
  "}"
  ")"
  "]"
  "end"
] @outdent

; What is left open
(ERROR
  [
    "begin"
    "object"
    "sig"
    "struct"
  ] @opener) @indent @extend

(ERROR
  [
    "->"
    "="
    "do"
    "else"
    "in"
    "let"
    "of"
    "then"
  ] @indent @extend)

; What a binding has goes on in the error
(_
  (let_binding) @anchor
  .
  (ERROR) @indent @extend)

(comment) @opaque
