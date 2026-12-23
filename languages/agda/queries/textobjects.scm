(function
  (lhs)
  (rhs
    "="
    (expr) @function.inside)) @function.around

[
  (data)
  (record)
] @class.around

(untyped_binding) @parameter.inside @parameter.around

(signature
  (field_name)
  (expr) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
