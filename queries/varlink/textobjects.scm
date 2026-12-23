(typedef
  value: (_) @class.inside) @class.around

(error
  value: (_) @class.inside) @class.around

(method
  input: (_)) @function.around

(struct
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(enum
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
