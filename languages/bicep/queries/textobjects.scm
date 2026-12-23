(user_defined_function
  "=>"
  (_) @function.inside) @function.around

[
  (module_declaration
    (object) @class.inside)
  (resource_declaration
    (object) @class.inside)
] @class.around

[
  (module_declaration)
  (resource_declaration)
] @class.around

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameter) @parameter.inside @parameter.around

(object_property
  ":"
  (_) @entry.inside) @entry.around

(array
  (_) @entry.inside @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
