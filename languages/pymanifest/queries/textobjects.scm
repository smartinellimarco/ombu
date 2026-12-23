(command) @entry.around

(command
  (keyword)
  .
  (_)+ @entry.inside)

(command
  (pattern) @parameter.inside @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
