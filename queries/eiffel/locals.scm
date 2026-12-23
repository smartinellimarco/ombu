[
  (attribute_or_routine)
  (feature_declaration)
  (inline_agent)
  (loop)
] @local.scope

(formal_arguments
  (entity_declaration_group
    (identifier) @local.definition.variable.parameter))

(local_declarations
  (entity_declaration_group
    (identifier) @local.definition.variable))

(iteration
  (identifier) @local.definition.variable)

(unqualified_call
  (identifier) @local.reference)

[
  (unqualified_call
    (identifier) @_
    (actuals))
  (call
    "."
    (unqualified_call
      (identifier) @_))
]
