(closure
  body: (_) @function.inside) @function.around

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(closure_variables
  ((ident) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(object
  ((entry
    (value) @entry.inside)
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
