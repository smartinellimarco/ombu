(lambda) @local.scope

(parameter_list
  (identifier) @local.definition.variable.parameter)

(option
  .
  (identifier) @local.definition.variable.parameter)

(variable_declaration
  (lhs
    (identifier) @local.definition.variable))

[
  (variable
    (identifier) @local.reference)
  (lhs
    (identifier) @local.reference)
]
