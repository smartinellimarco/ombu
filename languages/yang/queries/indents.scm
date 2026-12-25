; inherits: _semicolon
; From nvim-treesitter (Apache-2.0).

[
  (extension_statement)
  (statement)
] @indent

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
