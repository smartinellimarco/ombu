(function_declaration
  body: (_) @function.inside) @function.around

(method_declaration
  body: (_) @function.inside) @function.around

(primitive_declaration) @function.around

[
  (class_declaration)
  (type_declaration)
] @class.around

(comment) @comment.inside

(comment)+ @comment.around

(function_call
  "("
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(method_call
  "("
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)
