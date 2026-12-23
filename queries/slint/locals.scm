; From Helix (MPL-2.0).

[
  (callback_event)
  (component)
  (component_definition)
  (for_loop)
  (function_definition)
  (imperative_block)
] @local.scope

(function_definition
  arguments: (typed_identifier
    name: (simple_identifier) @local.definition.variable.parameter))

(expression
  (simple_identifier) @local.reference)

(member_access
  member: (expression
    (simple_identifier) @_))
