[
  (for_expression)
  (with_expression)
] @local.scope

(rule_definition
  name: (identifier) @local.definition.type)

(for_expression
  name: (identifier) @local.definition.variable.parameter)

(declaration
  name: (identifier) @local.definition.variable.parameter)

(identifier) @local.reference
