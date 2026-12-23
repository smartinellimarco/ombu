[
  (field_initializer
    value: (_) @entry.inside)
  (map_entry
    value: (_) @entry.inside)
] @entry.around

(list_expression
  (_) @entry.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
