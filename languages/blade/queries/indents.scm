; inherits: html
; From nvim-treesitter (Apache-2.0).

[
  (conditional)
  (envoy)
  (fragment)
  (livewire)
  (loop)
  (once)
  (php_statement)
  (section)
  (stack)
  (switch)
  (verbatim)
] @indent

[
  (conditional_keyword)
  (directive_end)
] @outdent

(php_statement
  [
    "!!}"
    "}}"
  ] @outdent)

; What is left open
(ERROR
  (directive_start) @opener) @indent @extend

(php_only) @opaque

; <a
;     b="c"
(ERROR
  "<" @opener
  .
  (tag_name)) @indent @extend
