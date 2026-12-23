(call_expression
  (primary_expression) @parameter.inside @parameter.around)

(list
  ((primary_expression) @entry.inside
    .
    ","? @entry.around) @entry.around)

(block
  (assignment_statement
    (primary_expression) @entry.inside) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
