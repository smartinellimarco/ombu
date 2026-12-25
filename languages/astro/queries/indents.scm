; inherits: html
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(html_interpolation) @indent

; What is left open
(ERROR
  (start_tag) @opener) @indent @extend

(ERROR
  "<" @opener
  .
  (tag_name)) @indent @extend
