; From Helix (MPL-2.0).

(fn_define
  body: (_) @function.inside) @function.around

(declare) @function.around

(global_type
  (type) @class.inside) @class.around

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
