; From Helix (MPL-2.0).

[
  (struct
    "{"
    (_)* @class.inside
    "}")
  (union
    "{"
    (_)* @class.inside
    "}")
] @class.around

(field
  (default_val
    (_) @entry.inside)) @entry.around

(pair
  value: (_) @entry.inside) @entry.around

(type_expr_params
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around

(doc_comment) @comment.inside @comment.around
