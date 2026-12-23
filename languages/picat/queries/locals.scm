; From Helix (MPL-2.0).

[
  (action_rule)
  (function_fact)
  (function_rule)
  (nonbacktrackable_predicate_rule)
  (predicate_fact)
  (predicate_rule)
  (list_comprehension)
] @local.scope

(parameters
  (variable) @local.definition.variable.parameter)

(variable) @local.reference

((variable) @_
  (#eq? @_ "_"))
