(field
  (value) @entry.inside) @entry.around

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(list_lit
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
