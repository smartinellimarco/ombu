(section
  .
  (_)
  .
  (_)* @class.inside) @class.around

(macro
  "}}"
  .
  (_)* @function.inside
  "{{/") @function.around

(macro
  "/}}") @function.around

(attribute
  value: (_)? @parameter.inside) @parameter.around

(list_item
  .
  (list_marker)
  (_)* @entry.inside) @entry.around

(table_cell
  (content)? @entry.inside) @entry.around

(table_header
  (content)? @entry.inside) @entry.around

((macro
  name: (macro_name) @_name
  (raw_text) @comment.inside) @comment.around
  (#eq? @_name "comment"))
