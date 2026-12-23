(normal_command
  "("
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(pair
  value: (_) @entry.inside) @entry.around

(list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
