; inherits: go
; From Helix (MPL-2.0).

[
  (component_declaration
    (component_block) @function.inside)
  (css_declaration
    (css_property)+ @function.inside)
  (script_declaration
    (script_block) @function.inside)
] @function.around

(element
  (tag_start)
  (_)* @xml-element.inside
  (tag_end)) @xml-element.around

(element
  (self_closing_tag)) @xml-element.around

(attribute
  value: (_) @entry.inside) @entry.around

(element_comment) @comment.inside @comment.around
