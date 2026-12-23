(fn_definition
  "{"
  .
  (_)* @function.inside
  "}") @function.around

(param_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(fn_call
  callee: (_)
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array_expr
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
