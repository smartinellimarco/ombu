[
  (element)
  (script_element)
] @indent

(self_closing_tag) @indent

(end_tag) @outdent

(start_tag
  ">" @outdent)

(self_closing_tag
  "/>" @outdent)

; What is left open
(ERROR
  [
    "<"
    (start_tag)
  ] @opener) @indent @extend

(comment) @opaque
