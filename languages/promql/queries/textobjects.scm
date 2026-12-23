(function_args
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(label_selectors
  ((label_matcher
    (label_value) @entry.inside) @entry.around
    .
    ","? @entry.around))

(comment) @comment.inside

(comment)+ @comment.around
