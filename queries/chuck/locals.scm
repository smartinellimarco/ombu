[
  (block)
  (for_each_loop)
  (for_loop)
  (function_definition)
  (method_definition)
] @local.scope

[
  (function_definition
    parameter: (variable_declaration
      (variable_identifier) @local.definition.variable.parameter))
  (method_definition
    parameter: (variable_declaration
      (variable_identifier) @local.definition.variable.parameter))
]

(chuck_operation
  (variable_declaration
    (variable_identifier) @local.definition.variable))

(variable_identifier) @local.reference

[
  (function_call
    .
    (variable_identifier) @_)
  (member_identifier
    (_)
    .
    (variable_identifier) @_)
]
