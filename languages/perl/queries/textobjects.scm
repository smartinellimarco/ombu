; From Helix (MPL-2.0).

(subroutine_declaration_statement
  body: (_) @function.inside) @function.around

(method_declaration_statement
  body: (_) @function.inside) @function.around

(anonymous_subroutine_expression
  body: (_) @function.inside) @function.around

(package_statement
  (block)? @class.inside) @class.around

(class_statement
  (block)? @class.inside) @class.around

(signature
  (_) @parameter.inside @parameter.around)

(list_expression
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

[
  (comment)
  (pod)
] @comment.inside

(comment)+ @comment.around

(pod) @comment.around
