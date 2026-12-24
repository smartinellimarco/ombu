; From Helix (MPL-2.0).

[
  (let_expression)
  (private_function)
  (public_function)
  (read_only_function)
] @local.scope

(function_parameter
  (identifier) @local.definition.variable.parameter)

(let_expression
  (local_bindings
    (local_binding
      .
      (identifier) @local.definition.variable)))

(constant_definition
  (identifier) @local.definition.constant)

(identifier) @local.reference

[
  (contract_function_call
    operator: (identifier) @_)
  (contract_principal_lit
    (identifier) @_)
  (function_signature
    (identifier) @_)
  (tuple_lit
    key: (identifier) @_)
  (tuple_type
    key: (identifier) @_)
]
