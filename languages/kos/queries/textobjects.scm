(function_decl
  (compound_statement) @function.inside) @function.around

(function_literal
  [
    (compound_statement) @function.inside
    (_) @function.inside
  ]
  .) @function.around

(constructor_literal
  (compound_statement) @function.inside) @function.around

(class_decl
  (class_body) @class.inside) @class.around

(class_literal
  (class_body) @class.inside) @class.around

(parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array
  ((array_element) @entry.inside
    .
    ","? @entry.around) @entry.around)

(object
  ((property
    ":"
    .
    (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
