(rule_decl
  [
    (attributes)
    (lhs)
    (rhs)
  ]* @function.inside) @function.around

(query_decl
  (lhs_expression)* @function.inside) @function.around

(function_decl
  (block
    "{"
    .
    (_)* @function.inside
    "}")) @function.around

(type_declaration
  (field_decl)* @class.inside) @class.around

(constraints
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(method_call
  method: (_)
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
