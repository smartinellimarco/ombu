(rule
  (rule_body) @function.inside) @function.around

(alternative) @entry.inside @entry.around

(comment) @comment.inside

(comment)+ @comment.around
