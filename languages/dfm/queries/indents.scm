[
  (binary)
  (collection)
  (item)
  (list)
  (object)
] @indent

; A long string is in the lines after the name
(property
  "=" @anchor
  value: (string) @indent)

[
  "end"
  ")"
  ">"
  "}"
] @outdent

; What is left open
(ERROR
  [
    "="
    "inherited"
    "inline"
    "item"
    "object"
  ] @opener) @indent @extend

(ERROR
  "<" @opener) @indent @extend
