(function_definition
  block: (_) @function.inside) @function.around

(struct_definition
  fields: (_) @class.inside) @class.around

(parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(struct_fields
  ((field_definition) @entry.inside
    .
    ";" @entry.around) @entry.around)

(initializer_list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
