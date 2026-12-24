; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; The code of <script> and <style> starts at the margin
[
  (element)
  (template_element)
] @indent

(self_closing_tag) @indent

((end_tag) @outdent
  (#not-has-parent? @outdent "script_element" "style_element"))

; What follows `>` in its line goes with it, inside: `>text</a`
((element
  (start_tag
    ">" @outdent)
  .
  (_) @_next)
  (#not-same-line? @outdent @_next))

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

(self_closing_tag
  "/>" @outdent)

(end_tag
  ">" @outdent)

(interpolation) @indent

"}}" @outdent

(comment) @opaque
