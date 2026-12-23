; inherits: _css
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

"@scope" @keyword.directive

"to" @keyword

(important_value) @keyword.storage.modifier

[
  "<"
  "<="
  ">="
] @operator

(page_selector
  (class_name) @attribute)

(attribute_flag) @keyword.storage.modifier

; if(style(--a: b): red; else: blue)
((arguments
  (plain_value) @keyword.control.conditional)
  (#eq? @keyword.control.conditional "else"))
