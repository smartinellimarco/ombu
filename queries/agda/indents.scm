[
  (abstract)
  (data)
  (fields)
  (instance)
  (mutual)
  (postulate)
  (primitive)
  (private)
  (record)
  (where)
] @indent @extend

; f x =
;   …
((rhs
  "=" @_sign
  .
  (expr) @_value) @indent
  (#not-same-line? @_sign @_value))

(ERROR
  "=" @indent @extend
  .)

[
  (let)
  (do)
] @indent

"in" @outdent

(comment) @opaque
