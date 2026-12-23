(section
  .
  (_)
  .
  (_)* @class.inside) @class.around

(html_tag
  content: (_)* @xml-element.inside) @xml-element.around

(template_argument
  (template_param_value)? @parameter.inside) @parameter.around

[
  (ordered_list_item
    (list_item_content) @entry.inside)
  (table_cell
    (_
      (content) @entry.inside))
  (unordered_list_item
    (list_item_content) @entry.inside)
] @entry.around

(comment) @comment.inside

(comment)+ @comment.around
