(macro_definition
  body: (_)? @function.inside) @function.around

(block_definition
  body: (_)? @class.inside) @class.around

(pair
  value: (_) @entry.inside) @entry.around

(list
  (_) @entry.inside @entry.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
