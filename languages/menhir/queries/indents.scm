[
  (action)
  (new_rule)
  (old_rule)
  (production_group)
  (type)
] @indent

(declaration
  [
    (priority_keyword)
    "%attribute"
    "%on_error_reduce"
    "%parameter"
    "%start"
    "%token"
    "%type"
  ]) @indent

(expression
  (seq_expression) @indent)

[
  (action
    "}" @outdent)
  (new_rule
    ")" @outdent)
  (old_rule
    ")" @outdent)
  (old_rule
    ";" @outdent)
  (type
    ">" @outdent)
]

; | A
; | B { ... }
(production_group
  (_)
  "|" @outdent)

; What is left open
(ERROR
  [
    "%token"
    ":"
  ] @indent @extend)

(ERROR
  "|"
  .
  (producer) @indent @extend)

[
  (comment)
  (ocaml_comment)
] @opaque
