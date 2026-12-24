; From Helix (MPL-2.0).

(function_definition
  body: (_) @function.inside) @function.around

(preproc_function_def
  value: (_)? @function.inside) @function.around

(macro_definition
  body: (_) @function.inside) @function.around

(struct_specifier
  body: (_)? @class.inside) @class.around

(enum_specifier
  body: (_)? @class.inside) @class.around

(union_specifier
  body: (_)? @class.inside) @class.around

(parameter_list
  ((_) @parameter.inside . ","? @parameter.around) @parameter.around)

(argument_list
  ((_) @parameter.inside . ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around

(enumerator
  value: (_)? @entry.inside) @entry.around

(initializer_list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(initializer_pair
  value: (_) @entry.inside) @entry.around
