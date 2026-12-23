; From Helix (MPL-2.0).

(anon_fn
  body: (_)? @function.inside) @function.around

(fn_stmt
  body: (_)? @function.inside) @function.around

(local_fn_stmt
  body: (_)? @function.inside) @function.around

(type_fn_stmt
  body: (_)? @function.inside) @function.around

(type_stmt
  right: (_) @class.inside) @class.around

(table
  (field
    value: (_) @entry.inside) @entry.around)

(arglist
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(paramlist
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
