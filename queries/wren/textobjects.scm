; From Helix (MPL-2.0).

(class_definition
  (class_body) @class.inside) @class.around

[
  (getter_definition
    body: (_) @function.inside)
  (infix_operator_definition
    body: (_) @function.inside)
  (method_definition
    body: (_) @function.inside)
  (prefix_operator_definition
    body: (_) @function.inside)
  (setter_definition
    body: (_) @function.inside)
  (subscript_operator_definition
    body: (_) @function.inside)
  (subscript_setter_definition
    body: (_) @function.inside)
] @function.around

(call_body
  body: (_) @function.inside) @function.around

(parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(map
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
