(fundecl
  (funbody
    (bodyexpr) @function.inside)) @function.around

(puredecl
  (funbody
    (bodyexpr) @function.inside)) @function.around

(fnexpr
  (funbody
    (bodyexpr) @function.inside)) @function.around

(typedecl) @class.around

(typedecl
  (typebody) @class.inside)

(pparameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(matchrule) @entry.inside @entry.around

(constructor) @entry.inside @entry.around

[
  (linecomment)
  (blockcomment)
] @comment.inside

(linecomment)+ @comment.around

(blockcomment) @comment.around
