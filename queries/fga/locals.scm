; From Helix (MPL-2.0).

(condition_declaration) @local.scope

(param
  name: (identifier) @local.definition.variable.parameter)

[
  (condition_body
    (identifier) @local.reference)
  (parenthesized_condition
    (identifier) @local.reference)
  (bracket_condition
    (identifier) @local.reference)
  (braced_condition
    (identifier) @local.reference)
]
