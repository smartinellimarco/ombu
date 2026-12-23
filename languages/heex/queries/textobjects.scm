; From Helix (MPL-2.0).

(tag
  (start_tag)
  .
  (_)* @xml-element.inside
  .
  (end_tag)) @xml-element.around

(component
  (start_component)
  .
  (_)* @xml-element.inside
  .
  (end_component)) @xml-element.around

(slot
  (start_slot)
  .
  (_)* @xml-element.inside
  .
  (end_slot)) @xml-element.around

[
  (self_closing_component)
  (self_closing_slot)
  (self_closing_tag)
] @xml-element.around

(attribute
  (_) @entry.inside
  .) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
