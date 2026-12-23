[
  (class_declaration
    body: (_) @class.inside)
  (enum_abstract_declaration
    body: (_) @class.inside)
  (enum_declaration
    body: (_) @class.inside)
  (interface_declaration
    body: (_) @class.inside)
] @class.around

(function_declaration
  body: (_)? @function.inside) @function.around

(function_declaration
  ((function_arg) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(call_expression
  arguments_list: (_) @parameter.inside @parameter.around
  .
  ","? @parameter.around)

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(map
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(object
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
