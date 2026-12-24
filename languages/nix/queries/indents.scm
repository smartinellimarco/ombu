; From Helix (MPL-2.0).

[
  (apply_expression)
  (attrset_expression)
  (formals)
  (interpolation)
  (let_attrset_expression)
  (list_expression)
  (parenthesized_expression)
  (rec_attrset_expression)
] @indent

; a = if b then
;   c
; else
;   d;
((binding
  expression: (_) @_value) @indent
  (#not-kind-eq? @_value "if_expression"))

((binding
  "=" @_sign
  expression: (if_expression) @_value) @indent
  (#not-same-line? @_sign @_value))

(if_expression
  "then" @anchor
  consequence: (_) @indent)

((if_expression
  "else" @anchor
  alternative: (_) @indent)
  (#not-kind-eq? @indent "if_expression"))

(let_expression
  "let" @anchor
  (binding_set) @indent)

[
  ")"
  "]"
  "}"
] @outdent

; What is left open
(ERROR
  "let" @opener) @indent @extend

(ERROR
  (attrpath) @opener
  .
  "=") @indent @extend

; The one of an `else if` counts from its `else`
((ERROR
  _ @_before
  .
  "if" @opener
  .
  (_)
  .
  "then") @indent @extend
  (#not-kind-eq? @_before "else"))

(ERROR
  [
    "else"
    "then"
  ] @indent @extend)

[
  (block_comment)
  (indented_string_expression)
] @opaque
