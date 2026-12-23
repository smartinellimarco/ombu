; From Helix (MPL-2.0).

(preproc_multiline_macro
  body: (body) @function.inside) @function.around

[
  (struc_declaration
    body: (_) @class.inside)
  (struc_instance
    body: (_) @class.inside)
] @class.around

(operands
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(preproc_function_def_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
