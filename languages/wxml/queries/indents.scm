[
  (element)
  (script_element)
] @indent

[
  (interpolation)
  (self_closing_tag)
] @indent

[
  "}}"
  (end_tag)
] @outdent

(start_tag
  ">" @outdent)

(self_closing_tag
  "/>" @outdent)

(comment) @opaque
