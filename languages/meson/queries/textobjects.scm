(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(named_argument
  value: (_) @entry.inside) @entry.around

(dictionary
  ((pair
    value: (_) @entry.inside) @entry.around
    .
    ","? @entry.around))

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
