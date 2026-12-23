; From Helix (MPL-2.0).

(element
  (start_tag)
  (_)* @xml-element.inside
  (end_tag)) @xml-element.around

(element
  [
    (self_closing_tag)
    (start_tag)
  ]
  .) @xml-element.around

(template_element
  (start_tag)
  (_)* @xml-element.inside
  (end_tag)) @xml-element.around

(script_element
  (raw_text) @xml-element.inside) @xml-element.around

(style_element
  (raw_text) @xml-element.inside) @xml-element.around

(attribute
  (_)
  (_) @entry.inside) @entry.around

(directive_attribute
  (quoted_attribute_value) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
