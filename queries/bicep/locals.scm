; From nvim-treesitter (Apache-2.0).

[
  (for_statement)
  (infrastructure)
  (lambda_expression)
  (user_defined_function)
] @local.scope

[
  (parameter_declaration
    .
    (identifier) @local.definition.variable.parameter)
  (parameter
    .
    (identifier) @local.definition.variable.parameter)
]

[
  (module_declaration
    .
    (identifier) @local.definition.namespace)
  (import_functionality
    "as"
    .
    (identifier) @local.definition.namespace)
]

[
  (for_loop_parameters
    [
      (loop_enumerator)
      (loop_variable)
    ] @local.definition.variable)
  (variable_declaration
    .
    (identifier) @local.definition.variable)
  (resource_declaration
    .
    (identifier) @local.definition.variable)
]

(identifier) @local.reference

[
  (call_expression
    function: (identifier) @_)
  (object_property
    .
    (identifier) @_
    ":")
  (type
    (identifier) @_)
]
