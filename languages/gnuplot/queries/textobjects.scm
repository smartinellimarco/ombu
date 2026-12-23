(def_func
  (function)
  (_) @function.inside) @function.around

(parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
