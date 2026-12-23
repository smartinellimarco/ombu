(subroutine_block
  (block) @function.inside) @function.around

(labeled_expression
  (block) @function.inside) @function.around

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(hll_argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameter_declaration
  macro: (macro) @parameter.inside @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
