; From nvim-treesitter (Apache-2.0).

[
  (block)
  (extension_statement)
  (statement)
] @indent

"}" @outdent

; What is left open
(ERROR
  [
    (plus_symbol)
    (statement_keyword)
  ] @indent @extend)

[
  (comment)
  (string)
] @opaque
