[
  (caveat_definition
    expr: (_) @function.inside)
  (permission
    expr: (_) @function.inside)
] @function.around

(object_definition) @class.around

(relation
  expr: (_) @entry.inside) @entry.around

(caveat_definition
  (parameter) @parameter.inside)

(comment) @comment.inside

(comment)+ @comment.around
