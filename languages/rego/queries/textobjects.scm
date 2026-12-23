(rule) @function.around

(block
  (query) @function.inside)

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(object
  ((pair
    value: (_) @entry.inside) @entry.around
    .
    ","? @entry.around))

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(set
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
