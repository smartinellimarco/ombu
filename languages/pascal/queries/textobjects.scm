; From Helix (MPL-2.0).

(defProc
  body: (_) @function.inside) @function.around

(declType
  type: [
    (declClass)
    (declIntf)
  ] @class.inside) @class.around

(declArgs
  ((declArg) @parameter.inside
    .
    ";"? @parameter.around) @parameter.around)

(exprArgs
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(declField) @entry.inside @entry.around

(declEnumValue) @entry.inside @entry.around

(comment) @comment.inside

(comment)+ @comment.around
