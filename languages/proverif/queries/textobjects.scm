[
  (letfun_declaration
    body: (_) @function.inside)
  (process_declaration
    body: (_) @function.inside)
] @function.around

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(types
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(tuple
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
