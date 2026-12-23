; From Helix (MPL-2.0).

[
  (function_declaration_statement)
  (interface_member)
  (operation_statement)
] @function.around

[
  (enum_statement
    (enum_body) @class.inside)
  (interface_statement
    (interface_body) @class.inside)
  (model_statement
    (model_expression) @class.inside)
  (namespace_statement
    (namespace_body) @class.inside)
  (union_statement
    (union_body) @class.inside)
] @class.around

(model_body
  (model_property
    type: (_) @entry.inside) @entry.around)

(object_member
  value: (_) @entry.inside) @entry.around

[
  (enum_member)
  (union_variant)
] @entry.around

(operation_arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(function_parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(expression_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

[
  (multi_line_comment)
  (single_line_comment)
] @comment.inside

(multi_line_comment) @comment.around

(single_line_comment)+ @comment.around
