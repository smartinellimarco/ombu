(function_definition
  logic: (_) @function.inside) @function.around

(function_definition
  (parameter) @parameter.inside @parameter.around)

[
  (derives
    (term) @entry.inside @entry.around)
  (select
    (term) @entry.inside @entry.around)
]

(comment) @comment.inside

(comment)+ @comment.around
