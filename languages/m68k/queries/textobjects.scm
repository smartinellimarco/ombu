(macro_definition
  body: (element_list) @function.inside) @function.around

(macro_call
  arguments: (argument_list
    (_) @parameter.inside @parameter.around))

(comment)+ @comment.inside @comment.around
