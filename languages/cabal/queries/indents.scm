[
  (elif_clause)
  (else_clause)
  (field)
  (if_clause)
  (section)
] @indent

"}" @outdent

; What is left open
[
  (elif_clause)
  (else_clause)
  (if_clause)
  (section)
] @extend

(field
  ":" @extend .)

(value
  (sign) @extend .)
