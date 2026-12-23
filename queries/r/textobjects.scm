; From Helix (MPL-2.0).

(function_definition
  body: (_) @function.inside) @function.around

(parameters
  ((_) @parameter.inside
    .
    (comma)? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    (comma)? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
