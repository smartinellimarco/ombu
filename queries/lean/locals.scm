; From Helix (MPL-2.0).

[
  (declaration)
  (forall)
  (exists)
  (fun)
  (match_alt)
  (by)
  (do_block)
] @local.scope

[
  (explicit_binder
    name: (identifier) @local.definition.variable.parameter)
  (implicit_binder
    name: (identifier) @local.definition.variable.parameter)
  (instance_binder
    name: (identifier) @local.definition.variable.parameter)
  (strict_implicit_binder
    name: (identifier) @local.definition.variable.parameter)
]

(binders
  (identifier) @local.definition.variable.parameter)

(identifier) @local.reference

[
  (attributes
    (identifier) @_)
  (field
    name: (identifier) @_)
  (struct_field
    name: (identifier) @_)
  (proj
    field: (identifier) @_)
]
