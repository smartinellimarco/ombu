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

(attribute
  name: (_)
  value: (_) @entry.inside) @entry.around

(snippet_block) @function.around

(snippet_parameters
  parameter: (_) @parameter.inside @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
