(module
  [
    "("
    "{"
  ]
  _* @class.inside
  [
    ")"
    "}"
  ]) @class.around

(property
  value: (_) @entry.inside) @entry.around

(select_case
  value: (_) @entry.inside) @entry.around

(assignment
  right: (_) @entry.inside) @entry.around

(list_expression
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(condition
  ([
    (interpreted_string_literal)
    (raw_string_literal)
  ] @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
