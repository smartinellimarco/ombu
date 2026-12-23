(function_definition
  value: (_) @function.inside) @function.around

(definition
  value: (_) @function.inside) @function.around

(lambda
  value: (_) @function.inside) @function.around

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(values
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(rule
  expression: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
