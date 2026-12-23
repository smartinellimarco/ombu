(function_definition
  body: (_) @function.inside) @function.around

(preprocessor_macro_definition
  body: (_)? @function.inside) @function.around

(probe_point_definition
  body: (_) @function.inside) @function.around

(probe_point_alias_prologue
  body: (_) @function.inside) @function.around

(probe_point_alias_epilogue
  body: (_) @function.inside) @function.around

(function_definition
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(preprocessor_macro_definition
  "("
  parameter: (_) @parameter.inside @parameter.around
  .
  ","? @parameter.around)

(call_expression
  "("
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(preprocessor_macro_expansion
  "("
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(probe_point_component
  parameter: (_) @parameter.inside @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
