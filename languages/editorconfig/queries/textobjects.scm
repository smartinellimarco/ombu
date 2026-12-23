(section) @class.around

(section
  (header)
  .
  (_)+ @class.inside)

(pair
  value: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
