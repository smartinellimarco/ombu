[
  (arrow_function)
  (block)
  (case)
  (catch_clause)
  (for_expression)
  (function_declaration)
  (function_expression)
] @local.scope

(parameter
  name: (identifier) @local.definition.variable.parameter)

(arrow_function
  parameter: (identifier) @local.definition.variable.parameter)

(catch_clause
  name: (identifier) @local.definition.variable.parameter)

(local_declaration
  (variable
    name: (identifier) @local.definition.variable))

(capture
  name: (identifier) @local.definition.variable)

(for_expression
  binding: (identifier) @local.definition.variable)

(for_expression
  binding: (pair
    (identifier) @local.definition.variable))

(identifier) @local.reference

[
  (member_expression
    member: (identifier) @_)
  (metadata
    name: (identifier) @_)
  (object_field
    name: (identifier) @_)
  (path
    (identifier) @_)
  (type
    name: (identifier) @_)
]
