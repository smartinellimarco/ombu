; inherits: go
[
  (component_block)
  (component_switch_expression_case)
  (component_switch_default_case)
  (css_declaration)
  (dynamic_class_attribute_value)
  (rawgo_block)
  (script_block)
  (script_element)
  (style_element)
] @indent

((element
  (tag_start
    name: (_) @_tag)) @indent
  (#not-any-of? @_tag "area"
    "base" "br" "col" "embed" "hr" "img" "input" "link" "meta" "source" "track" "wbr"))

; These end where they start
((element
  (tag_start
    name: (_) @_tag) @indent)
  (#any-of? @_tag "area" "base" "br" "col" "embed" "hr" "img" "input" "link" "meta" "source" "track" "wbr"))

(self_closing_tag) @indent

[
  (script_tag_end)
  (style_tag_end)
  (tag_end)
  "/>"
  "}}"
] @outdent

(tag_start
  ">" @outdent)

[
  (component_switch_default_case)
  (component_switch_expression_case)
] @extend

; What is left open
(ERROR
  [
    "<"
    (tag_start)
  ] @opener) @indent @extend
