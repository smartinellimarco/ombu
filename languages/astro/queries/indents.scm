; inherits: html
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (attribute_interpolation)
  (html_interpolation)
] @indent

"}" @outdent

; What is left open
(ERROR
  (start_tag) @opener) @indent @extend

(ERROR
  "<" @opener
  .
  (tag_name)) @indent @extend
