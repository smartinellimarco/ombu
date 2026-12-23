[
  (function_declaration
    body: (_) @function.inside)
  (get_method_declaration
    body: (_) @function.inside)
  (method_declaration
    body: (_) @function.inside)
] @function.around

[
  (enum_declaration
    body: (_) @class.inside)
  (struct_declaration
    body: (_) @class.inside)
] @class.around

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

[
  (enum_member_declaration)
  (struct_field_declaration)
] @entry.around

(instance_argument
  value: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
