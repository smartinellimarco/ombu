(module_definition
  "{"
  (_)* @class.inside
  "}") @class.around

(operator_definition
  rhs: (_) @function.inside) @function.around

(typed_argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(list_literal
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
