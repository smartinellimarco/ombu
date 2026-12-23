; From Helix (MPL-2.0).

(recipe
  (recipe_body)? @function.inside) @function.around

(function
  (expression) @function.inside) @function.around

(assignment
  (expression) @entry.inside) @entry.around

(assert_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(function_call_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(function_decl_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(recipe_parameters
  [
    (recipe_parameter)
    (variadic_parameter)
  ] @parameter.inside @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
