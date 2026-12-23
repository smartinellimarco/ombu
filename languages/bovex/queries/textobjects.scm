(function_clause
  body: (_) @function.inside) @function.around

(fn_expression
  (match
    value: (_) @function.inside)) @function.around

(function_clause
  parameter: (_) @parameter.inside @parameter.around)

[
  (datatype_declaration)
  (object_declaration)
] @class.around

[
  (field
    value: (_) @entry.inside)
  (field_pattern)
  (field_type
    type: (_) @entry.inside)
] @entry.around

[
  (comment)
  (layout_comment)
] @comment.inside @comment.around
