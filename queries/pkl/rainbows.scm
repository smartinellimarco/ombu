[
  (annotation)
  (argumentList)
  (classBody)
  (constrainedType)
  (forGenerator)
  (functionLiteralType)
  (ifExpr)
  (importExpr)
  (letExpr)
  (memberPredicate)
  (objectBody)
  (objectEntry)
  (parameterList)
  (parenthesizedExpr)
  (parenthesizedType)
  (readExpr)
  (stringInterpolation)
  (subscriptExpr)
  (superSubscriptExpr)
  (throwExpr)
  (traceExpr)
  (typeArgumentList)
  (typeParameterList)
  (whenGenerator)
] @rainbow.scope

[
  "("
  ")"
  "["
  "[["
  "]"
  "]]"
  "{"
  "}"
] @rainbow.bracket

(typeArgumentList
  [
    "<"
    ">"
  ] @rainbow.bracket)

(typeParameterList
  [
    "<"
    ">"
  ] @rainbow.bracket)

(stringInterpolation
  [
    "\\("
    "\\#("
    "\\##("
    "\\###("
    "\\####("
    "\\#####("
    "\\######("
  ] @rainbow.bracket)
