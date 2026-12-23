(function_definition
  [
    asm_body: (_) @function.inside
    body: (_) @function.inside
  ]) @function.around

(parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(tensor_expression
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(function_application
  arguments: (parenthesized_expression
    (_) @parameter.inside @parameter.around))

(method_call
  arguments: (parenthesized_expression
    (_) @parameter.inside @parameter.around))

(tuple_expression
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
