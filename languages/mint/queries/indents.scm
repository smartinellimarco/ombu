[
  (arguments)
  (array)
  (block)
  (body)
  (case_branch)
  (case_expression)
  (connect)
  (constant_definition)
  (css_block)
  (field_list)
  (html_fragment)
  (let_expression)
  (map)
  (parameters)
  (parenthesized_expression)
  (property_definition)
  (record)
  (record_update)
  (self_closing_tag)
  (start_tag)
  (state_definition)
  (tuple)
  (type_arguments)
  (variant_list)
] @indent

(html_element
  (end_tag)) @indent

[
  ")"
  "/>"
  "</>"
  "]"
  "}"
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
