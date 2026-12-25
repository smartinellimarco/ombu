[
  (array)
  (block)
  (case_branch)
  (case_expression)
  (connect)
  (constant_definition)
  (html_fragment)
  (let_expression)
  (map)
  (property_definition)
  (self_closing_tag)
  (start_tag)
  (state_definition)
] @indent

(html_element
  (end_tag)) @indent

[
  "/>"
  "</>"
  (end_tag)
] @outdent

(start_tag
  ">" @outdent)

; What is left open
(ERROR
  [
    "<"
    "<>"
    "case"
    (start_tag)
  ] @opener) @indent @extend

(ERROR
  [
    "="
    "=>"
    "else"
  ] @indent @extend)

[
  (comment)
  (here_document)
  (js)
] @opaque
