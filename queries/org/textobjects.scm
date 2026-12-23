(section
  headline: (_)
  .
  (_)+ @class.inside) @class.around

(block
  contents: (_) @function.inside) @function.around

(listitem
  contents: (_)+ @entry.inside) @entry.around

(cell
  contents: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
