(classMethod
  (methodHeader)
  (_) @function.inside) @function.around

(objectMethod
  (methodHeader)
  (_) @function.inside) @function.around

(functionLiteralExpr
  (parameterList)
  (_) @function.inside) @function.around

(clazz
  (classBody)? @class.inside) @class.around

(classProperty
  (identifier)
  (_) @entry.inside
  .) @entry.around

(objectProperty
  (identifier)
  (_) @entry.inside
  .) @entry.around

(objectEntry
  valueExpr: (_) @entry.inside) @entry.around

(objectElement) @entry.around

(argumentList
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameterList
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(lineComment) @comment.inside

(lineComment)+ @comment.around

(blockComment) @comment.inside @comment.around
