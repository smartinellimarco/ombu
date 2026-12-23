(line_number_statement
  line_number: (_)
  (_) @entry.inside) @entry.around

(data_statement
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around

(rem_statement) @comment.inside @comment.around
