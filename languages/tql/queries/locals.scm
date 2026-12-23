(lambda_expression) @local.scope

(lambda_expression
  parameter: (identifier) @local.definition.variable.parameter)

(primary_expression
  (identifier) @local.reference)
