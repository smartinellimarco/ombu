; From Helix (MPL-2.0).

[
  (argumentList)
  (extendsOrAmendsClause)
  (functionLiteralExpr)
  (importClause)
  (importGlobClause)
  (letExpr)
] @indent

; a
;   .b()
;   .c()
([
  (qualifiedAccessExpr)
  (subscriptExpr)
] @indent
  (#breaks-in? @indent "qualifiedAccessExpr"))

([
  (additiveExpr)
  (comparisonExpr)
  (equalityExpr)
  (logicalAndExpr)
  (logicalOrExpr)
  (multiplicativeExpr)
  (nullCoalesceExpr)
  (pipeExpr)
  (typeCastExpr)
  (typeTestExpr)
] @indent
  (#breaks-in? @indent)
  (#outermost? @indent))

([
  (ifExpr
    ")" @_sign
    .
    (_) @indent)
  (ifExpr
    "else" @_sign
    .
    (_) @indent)
] @anchor
  (#not-eq? @indent "")
  (#not-same-line? @_sign @indent))

([
  (classMethod
    "=" @anchor
    .
    (_) @indent)
  (classProperty
    "=" @anchor
    .
    (_) @indent)
  (objectEntry
    "=" @anchor
    .
    (_) @indent)
  (objectMethod
    "=" @anchor
    .
    (_) @indent)
  (objectProperty
    "=" @anchor
    .
    (_) @indent)
  (typeAlias
    "=" @anchor
    .
    (_) @indent)
]
  (#not-eq? @indent "")
  (#not-same-line? @anchor @indent))

[
  (blockComment)
  (mlStringLiteralExpr)
] @opaque

; What is left open
((_
  [
    "="
    "else"
  ] @indent @extend
  .
  (unqualifiedAccessExpr
    (identifier) @_nothing))
  (#eq? @_nothing ""))

(ERROR
  [
    "->"
    "="
  ] @indent @extend .)

(ERROR
  (_) @_before
  .
  ")" @indent @extend)

(ERROR
  [
    "amends"
    "extends"
    "import"
    "import*"
  ] @indent @extend)

; a.b
;   .c()
([
  (qualifiedAccessExpr)
  (unqualifiedAccessExpr)
] @indent @extend
  (#match? @indent "^[a-z][\\w.]*$")
  (#not-has-parent? @indent "ifExpr")
  (#first-on-line? @indent))

(ERROR
  [
    "="
    "else"
  ] @indent @extend .)
