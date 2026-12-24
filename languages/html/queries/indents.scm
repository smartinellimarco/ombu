; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (element)
  (script_element)
  (style_element)
] @indent

(self_closing_tag) @indent

(end_tag) @outdent

; What follows `>` in its line goes with it, inside: `>text</a`
((element
  (start_tag
    ">" @outdent)
  .
  (_) @_next)
  (#not-same-line? @outdent @_next))

; `>text</a>` goes under `<a`
((element
  (start_tag
    ">" @outdent)
  (end_tag
    ">" @_end))
  (#same-line? @outdent @_end))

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
]

(self_closing_tag
  "/>" @outdent)

(end_tag
  ">" @outdent)

(comment) @opaque

; The blanks of these are of their text
((element
  (start_tag
    (tag_name) @_tag)) @opaque
  (#any-of? @_tag "pre" "textarea"))
