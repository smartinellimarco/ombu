(function_definition
  (lambda
    (chunk) @function.inside)) @function.around

(lambda
  (chunk) @function.inside) @function.around

(parameter_list
  (_) @parameter.inside @parameter.around)

(pair
  value: (_) @entry.inside) @entry.around

(list
  (_) @entry.inside @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
