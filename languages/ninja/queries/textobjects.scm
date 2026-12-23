[
  (build
    (body)? @function.inside)
  (rule
    (body) @function.inside)
] @function.around

(pool
  (body) @class.inside) @class.around

(outputs
  (path) @parameter.inside @parameter.around)

(dependencies
  (path) @parameter.inside @parameter.around)

(let
  value: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
