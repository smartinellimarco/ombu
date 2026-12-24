(function_definition
  body: (_) @function.inside) @function.around

(method_definition
  body: (_) @function.inside) @function.around

(class_definition
  body: (_) @class.inside) @class.around

(enum_definition
  body: (_) @class.inside) @class.around

(hash_entry
  value: (_) @entry.inside) @entry.around

(array_literal
  (_) @entry.inside @entry.around)

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
