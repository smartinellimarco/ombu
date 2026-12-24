(lambda_expression) @local.scope

(lambda_expression
  parameters: (identifier) @local.definition.variable.parameter)

(parameters
  (identifier) @local.definition.variable.parameter)

(identifier) @local.reference
