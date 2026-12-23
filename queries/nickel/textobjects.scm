(fun_expr
  t: (_) @function.inside) @function.around

(fun_expr
  pats: (_) @parameter.inside @parameter.around)

(uni_record) @class.inside @class.around

(field_def
  t: (term) @entry.inside) @entry.around

((atom
  (term) @entry.inside @entry.around
  .
  ","? @entry.around))

(match_branch
  body: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
