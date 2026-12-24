; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (block)
  (group)
  (item)
] @indent

[
  ")"
  "}"
] @outdent

[
  (comment)
  (raw_blck)
  (string)
] @opaque

(content
  "[") @indent

(content
  "]" @outdent)

(math) @indent

(math
  "$" @outdent
  .)

; What is left open
(ERROR
  "$" @opener) @indent @extend
