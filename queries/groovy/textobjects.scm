(class_definition
  body: (_) @class.inside) @class.around

(function_definition
  body: (_) @function.inside) @function.around

(argument_list
  (closure) @function.inside @function.around)

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(map_item
  value: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around

(groovy_doc) @comment.inside @comment.around
