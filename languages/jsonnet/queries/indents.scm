(objforloop) @indent

[
  (comment)
  (string)
] @opaque

[
  (functioncall
    "(" @anchor)
  (anonymous_function
    "(" @anchor)
  (bind
    "(" @anchor)
  (field
    "(" @anchor)
] @indent

; What goes below its sign
((bind
  "=" @_sign
  .
  (comment)*
  .
  (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((field
  [
    ":"
    "::"
    ":::"
  ] @_sign
  .
  (comment)*
  .
  (_) @_value) @indent
  (#not-same-line? @_sign @_value))

; What is left open
(ERROR
  [
    "+"
    ":"
    "="
    "else"
    "then"
  ] @indent @extend)

; function(a)
;   b
(ERROR
  "function" @opener
  .
  "("
  (params)? @_params
  .
  ")" .) @indent @extend
