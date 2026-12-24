[
  (data)
  (exp_case)
  (exp_do)
  (exp_parens)
  (function)
  (implementation)
  (interface)
  (mutual)
  (namespace)
  (record)
  (signature)
] @indent

[
  (exp_case)
  (exp_do)
  (implementation)
  (interface)
  (namespace)
] @extend

; [ a
; , b
; ]
(exp_list
  "[" @anchor) @align

[
  ")"
  "]"
  "}"
] @outdent

(comment) @opaque
