(macro_statement
  body: (_)+ @function.inside) @function.around

(block_statement) @class.around

(array
  (_) @entry.around)

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment_tag) @comment.inside

(comment_tag)+ @comment.around
