; From Helix (MPL-2.0).

[
  (behavior)
  (constructor)
  (entity)
  (for)
  (lambda)
  (match_case)
  (method)
  (with)
] @local.scope

[
  (lambdaparam
    name: (identifier) @local.definition.variable.parameter)
  (param
    name: (identifier) @local.definition.variable.parameter)
]

(local
  name: (identifier) @local.definition.variable)

(for
  element: (idseq
    (identifier) @local.definition.variable))

(typeparam
  name: (identifier) @local.definition.type.parameter)

(identifier) @local.reference

[
  (field_access
    field: (identifier) @_)
  (named_arg
    name: (identifier) @_)
  (chain
    function: (identifier) @_)
]
