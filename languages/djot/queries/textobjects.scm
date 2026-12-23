(section
  content: (_)? @class.inside) @class.around

(code_block
  code: (_)? @function.inside) @function.around

(list_item
  content: (_)? @entry.inside) @entry.around

(table_cell) @entry.inside @entry.around

(comment
  content: (_) @comment.inside) @comment.around
