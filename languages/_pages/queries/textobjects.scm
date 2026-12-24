(element
  (start_tag)
  (_)* @xml-element.inside
  (end_tag)) @xml-element.around

(self_closing_tag) @xml-element.around

(attribute
  (attribute_name)
  (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
