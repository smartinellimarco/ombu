(section) @class.around

(section
  "{"
  .
  (_)+ @class.inside
  "}")

(assignment
  value: (_) @entry.inside) @entry.around

(keyword
  value: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
