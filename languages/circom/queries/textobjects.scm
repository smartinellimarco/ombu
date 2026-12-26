(template_definition
  body: (_) @class.inside) @class.around

(bus_definition
  body: (_) @class.inside) @class.around

(function_definition
  body: (_) @function.inside) @function.around

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array_expression
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
