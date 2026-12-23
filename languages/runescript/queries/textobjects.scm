(script
  [
    (array_declaration_statement)
    (assignment_statement)
    (block_statement)
    (declaration_statement)
    (empty_statement)
    (expression_statement)
    (if_statement)
    (return_statement)
    (switch_statement)
    (while_statement)
  ]* @function.inside) @function.around

(parameter_list
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(expression_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
