(section
  .
  (_)
  .
  (_)* @class.inside) @class.around

(element
  (start_tag)
  _* @xml-element.inside
  (end_tag)) @xml-element.around

(raw_element
  (raw_text)? @xml-element.inside) @xml-element.around

(gallery
  (gallery_item)* @xml-element.inside) @xml-element.around

(argument
  value: (_)? @parameter.inside) @parameter.around

(definition_item
  .
  (list_marker)
  (_)* @entry.inside) @entry.around

(ordered_item
  .
  (list_marker)
  (_)* @entry.inside) @entry.around

(unordered_item
  .
  (list_marker)
  (_)* @entry.inside) @entry.around

(table_cell
  (content)? @entry.inside) @entry.around

(table_header
  (content)? @entry.inside) @entry.around

(gallery_item) @entry.inside @entry.around

(comment) @comment.inside

(comment)+ @comment.around
