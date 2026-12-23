(section) @class.around

(section
  (section_name)
  "]"
  .
  (_)+ @class.inside)

(statement
  (value) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
