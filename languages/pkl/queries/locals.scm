[
  (classMethod)
  (clazz)
  (forGenerator)
  (functionLiteralExpr)
  (letExpr)
  (objectBody)
  (objectMethod)
  (typeAlias)
] @local.scope

(parameterList
  (typedIdentifier
    (identifier) @local.definition.variable.parameter))

(objectBodyParameters
  (typedIdentifier
    (identifier) @local.definition.variable.parameter))

(forGenerator
  (typedIdentifier
    (identifier) @local.definition.variable))

(letExpr
  (typedIdentifier
    (identifier) @local.definition.variable))

(typeParameter
  (identifier) @local.definition.type.parameter)

(unqualifiedAccessExpr
  (identifier) @local.reference
  .)

(declaredType
  (qualifiedIdentifier
    .
    (identifier) @local.reference
    .))
