(node
  "{"
  .
  (_)* @class.inside
  .
  "}") @class.around

(property
  value: (_)+ @entry.inside) @entry.around

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(preproc_params
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
