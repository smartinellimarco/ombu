; inherits: c
; From Helix (MPL-2.0).

; With its template
(template_declaration
  (function_definition
    body: (_) @function.inside)) @function.around

(template_declaration
  (class_specifier
    body: (_) @class.inside)) @class.around

(template_declaration
  (struct_specifier
    body: (_) @class.inside)) @class.around

(lambda_expression
  body: (_) @function.inside) @function.around

(class_specifier
  body: (_)? @class.inside) @class.around

(namespace_definition
  body: (_) @class.inside) @class.around

(template_parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(template_argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)
