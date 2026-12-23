(rule
  (conditions) @entry.around
  (command_list) @entry.inside @entry.around)

(conditions
  ((condition_expression) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
