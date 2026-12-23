[
  (abstract_declaration
    body: (_) @class.inside)
  (class_declaration
    body: (_) @class.inside)
  (enum_declaration
    body: (_) @class.inside)
  (interface_declaration
    body: (_) @class.inside)
] @class.around

[
  (arrow_function
    body: (_) @function.inside)
  (function_declaration
    body: (_)? @function.inside)
  (function_expression
    body: (_) @function.inside)
] @function.around

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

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
