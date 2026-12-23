(element_node
  (element_node_start)
  (_)* @xml-element.inside
  (element_node_end)) @xml-element.around

(element_node
  (element_node_void)) @xml-element.around

[
  (script_element
    (raw_text) @xml-element.inside)
  (style_element
    (raw_text) @xml-element.inside)
] @xml-element.around

(attribute_node
  (attribute_name)
  (_) @entry.inside) @entry.around

(hash_pair
  value: (_) @entry.inside) @entry.around

(comment_statement) @comment.inside @comment.around
