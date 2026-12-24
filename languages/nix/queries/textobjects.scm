; From Helix (MPL-2.0).

(function_expression
  body: (_) @function.inside) @function.around

(formals
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(function_expression
  universal: (identifier) @parameter.inside @parameter.around)

[
  (attrset_expression)
  (rec_attrset_expression)
] @class.around

(binding
  expression: (_) @entry.inside) @entry.around

(list_expression
  element: (_) @entry.inside @entry.around)

[
  (block_comment)
  (doc_comment)
  (line_comment)
] @comment.inside

[
  (block_comment)
  (doc_comment)
  (line_comment)
]+ @comment.around
