[
  (lambda_expression)
  (let_expression)
] @local.scope

(lambda_expression
  label: (label) @local.definition.variable.parameter)

((let_binding
  label: (label) @local.definition.variable)
  (#not-match? @local.definition.variable "^[A-Z]"))

(identifier
  .
  (label) @local.reference)
