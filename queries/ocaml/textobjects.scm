; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(value_definition
  (let_binding
    (parameter)
    body: (_) @function.inside)) @function.around

(value_definition
  (let_binding
    body: [
      (fun_expression)
      (function_expression)
    ] @function.inside)) @function.around

(fun_expression
  body: (_) @function.inside) @function.around

(function_expression) @function.around

(method_definition
  body: (_) @function.inside) @function.around

(type_definition
  (type_binding
    body: (_) @class.inside)) @class.around

(module_definition
  (module_binding
    body: (_) @class.inside)) @class.around

(module_type_definition
  body: (_) @class.inside) @class.around

(class_definition
  (class_binding
    body: (_) @class.inside)) @class.around

(parameter) @parameter.inside @parameter.around

(application_expression
  argument: (_) @parameter.inside @parameter.around)

(field_expression
  body: (_) @entry.inside) @entry.around

(field_declaration) @entry.inside @entry.around

(constructor_declaration) @entry.inside @entry.around

(list_expression
  ((_) @entry.inside
    .
    ";"? @entry.around) @entry.around)

(array_expression
  ((_) @entry.inside
    .
    ";"? @entry.around) @entry.around)

(match_case
  body: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
