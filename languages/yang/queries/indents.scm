; inherits: _semicolon
; From nvim-treesitter (Apache-2.0).

; The level of a block is the one of its statement, whose argument can be in several lines
[
  (extension_statement)
  (module)
  (statement)
  (submodule)
] @indent

(block
  "{" @opener)

(block
  [
    "{"
    "}"
  ] @outdent)

; path "a"
;    + "b";
((string_concatenation
  .
  (string) @anchor
  .
  (plus_symbol) @_sign) @align
  (#first-on-line? @_sign)
  (#offset! @anchor 0 -2 0 0))

((string_concatenation
  .
  (string) @anchor
  .
  (plus_symbol) @_sign) @align
  (#not-first-on-line? @_sign))

; What is left open
(ERROR
  (statement_keyword) @indent @extend)

((ERROR
  (string) @anchor
  .
  (plus_symbol) @align @extend .)
  (#not-first-on-line? @align))

[
  (comment)
  (string)
] @opaque
