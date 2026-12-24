; From Helix (MPL-2.0).

; The grammar doesn't read a body between braces
(ERROR
  "{" @indent @extend)

(ERROR
  "(" @indent @extend)

[
  ")"
  "}"
] @outdent

(comment) @opaque
