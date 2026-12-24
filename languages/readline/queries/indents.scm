; From nvim-treesitter (Apache-2.0).

(conditional_construct) @indent

(ERROR
  "$if") @indent @extend

[
  "$else"
  "$endif"
] @outdent

; What is left open
(ERROR
  "$if" @opener) @indent @extend

(ERROR
  "$else" @outdent)
