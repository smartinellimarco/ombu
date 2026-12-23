(rule
  (rule_body
    (query) @function.inside)) @function.around

(rule_args
  (term) @parameter.inside @parameter.around)

(fn_args
  (expr) @parameter.inside @parameter.around)

(object
  (object_item
    value: (_) @entry.inside) @entry.around)

(array
  (term) @entry.inside @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
