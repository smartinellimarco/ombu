(clause) @function.around

(clause
  (rule
    body: (_) @function.inside)) @function.around

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(items
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
