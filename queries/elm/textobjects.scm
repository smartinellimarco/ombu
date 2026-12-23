; From Helix (MPL-2.0).

(value_declaration
  body: (_) @function.inside) @function.around

(anonymous_function_expr
  expr: (_) @function.inside) @function.around

(type_declaration) @class.around

(type_alias_declaration
  typeExpression: (_) @class.inside) @class.around

(function_declaration_left
  pattern: (_) @parameter.inside @parameter.around)

(anonymous_function_expr
  param: (_) @parameter.inside @parameter.around)

(function_call_expr
  arg: (_) @parameter.inside @parameter.around)

(list_expr
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(tuple_expr
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(field
  expression: (_) @entry.inside) @entry.around

(field_type
  typeExpression: (_) @entry.inside) @entry.around

(case_of_branch
  expr: (_) @entry.inside) @entry.around

(union_variant) @entry.inside @entry.around

[
  (line_comment)
  (block_comment)
] @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.around
