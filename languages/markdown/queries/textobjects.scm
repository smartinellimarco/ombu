(section
  [
    (atx_heading)
    (setext_heading)
  ]
  .
  (_)+ @class.inside) @class.around

(fenced_code_block
  (code_fence_content) @function.inside) @function.around

(list_item
  .
  (_)
  .
  (_)+ @entry.inside) @entry.around

(pipe_table_cell) @entry.inside @entry.around

((html_block) @comment.inside @comment.around
  (#match? @comment.inside "^<!--"))
