[
  (function_declaration)
  (sub_declaration)
] @local.scope

(parameter
  name: (identifier) @local.definition.variable.parameter)

[
  (function_declaration
    (dim_statement
      name: (identifier) @local.definition.variable))
  (sub_declaration
    (dim_statement
      name: (identifier) @local.definition.variable))
]

(identifier) @local.reference

(call_expression
  function: (identifier) @_)
