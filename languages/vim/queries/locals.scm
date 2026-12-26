; inherits: _vim

(function_declaration
  name: (identifier) @local.definition.function
  (#set! local.scope "parent"))

(parameters
  (identifier) @local.definition.variable.parameter)

(default_parameter
  name: (identifier) @local.definition.variable.parameter)

(lambda_expression
  (identifier) @local.definition.variable.parameter
  .
  [
    ","
    "->"
  ])
