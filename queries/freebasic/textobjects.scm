; From Helix (MPL-2.0).

[
  (function_declaration)
  (sub_declaration)
] @function.around

(parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(call_expression
  function: (_)
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
