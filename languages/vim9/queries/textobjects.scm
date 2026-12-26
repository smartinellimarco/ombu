; inherits: _vim

(function_signature) @function.around

(lambda_expression
  body: (_) @function.inside) @function.around

[
  (class_definition
    body: (_)* @class.inside)
  (interface_definition
    body: (_)* @class.inside)
  (enum_definition
    body: (_)* @class.inside)
] @class.around

(call_expression
  "("
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around
  ")")

(enum_value) @entry.around
