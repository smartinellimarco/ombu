(command) @entry.around

(command
  argument: (_) @parameter.inside @parameter.around)

(indexes
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
