; inherits: go
; From Helix (MPL-2.0).

[
  (component_block)
  (component_children_expression)
  (component_index_expression)
  (component_render)
  (component_switch_statement)
  (component_type_switch_statement)
  (conditional_attribute_block)
  (css_declaration)
  (doctype)
  (dynamic_class_attribute_value)
  (expression)
  (rawgo_block)
  (script_block)
  (script_block_text "{")
  (script_go_expression)
  (script_tag_end)
  (script_tag_start)
  (self_closing_script_tag)
  (self_closing_style_tag)
  (self_closing_tag)
  (spread_attributes)
  (style_tag_end)
  (style_tag_start)
  (tag_end)
  (tag_start)
  (void_element)
] @rainbow.scope

((element) @rainbow.scope
  (#set! rainbow.include-children))

[
  "/>"
  "</"
  "{!"
  "{{"
  "}}"
] @rainbow.bracket

(void_element ["<" ">"] @rainbow.bracket)
(tag_start ["<" ">"] @rainbow.bracket)
(style_tag_start ["<" ">"] @rainbow.bracket)
(script_tag_start ["<" ">"] @rainbow.bracket)
(self_closing_tag "<" @rainbow.bracket)
(self_closing_style_tag "<" @rainbow.bracket)
(self_closing_script_tag "<" @rainbow.bracket)
(doctype ">" @rainbow.bracket)
(tag_end ">" @rainbow.bracket)
(style_tag_end ">" @rainbow.bracket)
(script_tag_end ">" @rainbow.bracket)
