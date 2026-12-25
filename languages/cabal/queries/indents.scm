[
  (elif_clause)
  (else_clause)
  (field)
  (if_clause)
  (section)
] @indent

; What is left open
[
  (elif_clause)
  (else_clause)
  (if_clause)
  (section)
] @extend

(field
  ":" @extend .)

((field
  ":" @_sign
  .
  (value) @_value) @extend
  (#not-same-line? @_sign @_value))

(value
  (sign) @extend .)
