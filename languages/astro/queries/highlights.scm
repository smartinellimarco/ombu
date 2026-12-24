; inherits: _html
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Components
((tag_name) @type
  (#match? @type "^[A-Z]"))

((erroneous_end_tag_name) @type
  (#match? @type "^[A-Z]"))

; client:load, set:html
((attribute_name) @keyword.directive
  (#match? @keyword.directive "^(class|client|define|is|server|set|transition):"))

"---" @keyword.directive

[
  (attribute_interpolation
    [
      "{"
      "}"
    ] @punctuation.special)
  (html_interpolation
    [
      "{"
      "}"
    ] @punctuation.special)
]
