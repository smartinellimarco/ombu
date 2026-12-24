; From Helix (MPL-2.0).

(class_definition
  (class_body) @class.inside) @class.around

(function_definition
  (body) @function.inside) @function.around

(constructor_definition
  (body) @function.inside) @function.around

(lambda
  (body) @function.inside) @function.around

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

(pair
  value: (_) @entry.inside) @entry.around

(enumerator) @entry.inside @entry.around

(comment) @comment.inside

(comment)+ @comment.around
