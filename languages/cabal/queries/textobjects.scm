(section
  body: (_) @class.inside) @class.around

(field
  value: (_) @entry.inside) @entry.around

(comment)+ @comment.around

(comment) @comment.inside
