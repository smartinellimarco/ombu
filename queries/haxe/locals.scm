; From Helix (MPL-2.0).

[
  (block)
  (catch_clause)
  (for_statement)
  (function_declaration)
] @local.scope

(function_arg
  name: (identifier) @local.definition.variable.parameter)

(function_declaration
  body: (block
    (variable_declaration
      name: (identifier) @local.definition.variable)))

(for_statement
  binding: (identifier) @local.definition.variable)

(catch_clause
  name: (identifier) @local.definition.variable.parameter)

(identifier) @local.reference

[
  (call_expression
    object: (identifier) @_)
  (member_expression
    member: (identifier) @_)
  (metadata
    name: (identifier) @_)
  (type
    (identifier) @_)
  (pair
    .
    (identifier) @_)
]
