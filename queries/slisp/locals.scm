[
  (function_definition)
  (lambda_stmt)
  (let_stmt)
  (macro_definition)
] @local.scope

[
  (parameters
    (symbol) @local.definition.variable.parameter)
  (parameters
    (decons_stmt
      (symbol) @local.definition.variable.parameter))
  (decons_item
    (symbol) @local.definition.variable.parameter)
]

(let_bindings
  (decons_stmt
    (symbol) @local.definition.variable))

(symbol) @local.reference

[
  (function_definition
    name: (symbol) @_)
  (macro_definition
    name: (symbol) @_)
  (use_module_global
    (symbol) @_)
]
