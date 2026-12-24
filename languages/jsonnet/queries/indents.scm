[
  (array)
  (forloop)
  (object)
  (objforloop)
  (parenthesis)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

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
(([
  (bind
    "=" @_sign
    .
    (_) @_value)
  (field
    [
      ":"
      "::"
      ":::"
    ] @_sign
    .
    (_) @_value)
]) @indent
  (#not-same-line? @_sign @_value))
