; From Helix (MPL-2.0).

(grammar
  body: (_) @class.inside) @class.around

(rule
  body: (_) @function.inside) @function.around

(formals
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(params
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(singleline_comment) @comment.inside

(singleline_comment)+ @comment.around

(multiline_comment) @comment.inside @comment.around
