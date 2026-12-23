[
  (function_decl)
  (query_decl)
  (rule_decl)
] @local.scope

(formal_parameters
  (identifier) @local.definition.variable.parameter)

(parameters
  (parameter
    (identifier) @local.definition.variable.parameter))

(label
  (identifier) @local.definition.variable.parameter)

(identifier) @local.reference

[
  (method_call
    method: (identifier) @_)
  (qualified_type
    (qualified_name
      (identifier) @_))
]
