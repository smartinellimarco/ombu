(directive
  name: (_)
  .
  (_)+ @entry.inside) @entry.around

(matcher_definition
  name: (_)
  .
  (_)+ @entry.inside) @entry.around

(argument) @parameter.inside @parameter.around

(comment) @comment.inside

(comment)+ @comment.around
