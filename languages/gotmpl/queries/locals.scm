; From Helix (MPL-2.0).

[
  (if_action)
  (range_action)
  (block_action)
  (with_action)
  (define_action)
] @local.scope

(variable_definition
  variable: (variable) @local.definition.variable)

(range_variable_definition
  [
    (variable)
    (variable)
  ] @local.definition.variable)

(variable) @local.reference
