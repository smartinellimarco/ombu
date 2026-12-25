; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; The code of <script> and <style> starts at the margin
[
  (element)
  (template_element)
] @indent

(self_closing_tag) @indent

((end_tag) @outdent
  (#not-has-parent? @outdent "script_element" "style_element"))

; The element opens the level, and says where the `>` goes
(start_tag
  "<" @opener)

; What follows `>` in its line goes with it, inside: `>text</a`
((element
  (start_tag
    ">" @outdent)
  .
  (_) @_next)
  (#not-same-line? @outdent @_next))

(self_closing_tag
  "/>" @outdent)

(end_tag
  ">" @outdent)

[
  (element
    (start_tag
      ">" @outdent)
    .
    (end_tag))
  (element
    (start_tag
      ">" @outdent)
    .)
  (ERROR
    (start_tag
      ">" @outdent))
  (script_element
    (start_tag
      ">" @outdent))
  (style_element
    (start_tag
      ">" @outdent))
  (template_element
    (start_tag
      ">" @outdent))
]

; What is left open
((ERROR
  (start_tag
    (tag_name) @_tag) @opener) @indent @extend
  (#not-any-of? @_tag "script" "style"))

(ERROR
  "<" @opener
  .
  (tag_name)) @indent @extend

(comment) @opaque
