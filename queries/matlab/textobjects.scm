; From Helix (MPL-2.0).

(function_definition
  (block)? @function.inside) @function.around

(lambda
  expression: (_) @function.inside) @function.around

(class_definition) @class.inside @class.around

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(function_arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(row
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(property) @entry.inside @entry.around

(comment) @comment.inside @comment.around
