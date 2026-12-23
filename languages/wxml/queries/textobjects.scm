(element
  (start_tag)
  (_)* @xml-element.inside
  (end_tag)) @xml-element.around

(element
  (self_closing_tag)) @xml-element.around

(script_element
  (raw_text) @xml-element.inside) @xml-element.around

(attribute
  (_)
  (_) @entry.inside) @entry.around

(pair
  (_)
  (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
