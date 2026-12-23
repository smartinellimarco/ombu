(module
  (header_line)
  .
  name: (_)
  .
  (header_line)
  .
  (_)* @class.inside
  .
  (double_line)) @class.around

(operator_definition
  definition: (_) @function.inside) @function.around

(function_definition
  definition: (_) @function.inside) @function.around

[
  (pcal_macro
    (pcal_algorithm_body) @function.inside)
  (pcal_procedure
    (pcal_algorithm_body) @function.inside)
  (pcal_process
    (pcal_algorithm_body) @function.inside)
] @function.around

(operator_definition
  parameter: (_) @parameter.inside @parameter.around
  .
  ","? @parameter.around)

(finite_set_literal
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(tuple_literal
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around

(block_comment) @comment.inside @comment.around
