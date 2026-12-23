(function_statement
  (script_block)? @function.inside) @function.around

(class_method_definition
  (script_block)? @function.inside) @function.around

[
  (class_statement)
  (enum_statement)
] @class.around

(class_statement
  [
    (class_method_definition)
    (class_property_definition)
  ]+ @class.inside)

(enum_statement
  (enum_member)+ @class.inside)

(hash_entry
  (key_expression)
  (_) @entry.inside) @entry.around

(argument_expression_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

((class_method_parameter) @parameter.inside
  .
  ","? @parameter.around) @parameter.around

(comment) @comment.inside

(comment)+ @comment.around
