; From Helix (MPL-2.0).

(jsx_self_closing_element) @xml-element.inside @xml-element.around

(jsx_element
  open_tag: (_)
  (_)* @xml-element.inside
  close_tag: (_)) @xml-element.around
