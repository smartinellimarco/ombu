; From nvim-treesitter (Apache-2.0).

[
  (block)
  (declaration)
  (list_value)
] @indent

[
  "]"
  "}"
] @outdent

; What is left open
(ERROR
  ":" @indent @extend)

(comment) @opaque
