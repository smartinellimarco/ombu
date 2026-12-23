; inherits: go
; From Helix (MPL-2.0).

[
  (component_block)
  (component_render)
  (component_switch_statement)
  (conditional_attribute_block)
  (css_declaration)
  (doctype)
  (dynamic_class_attribute_value)
  (expression)
  (rawgo_block)
  (script_block)
  (spread_attributes)
] @rainbow.scope

((element) @rainbow.scope
  (#set! rainbow.include-children))

[
  "/>"
  "<"
  "</"
  ">"
  "{!"
  "{{"
  "}}"
] @rainbow.bracket
