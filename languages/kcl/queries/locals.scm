[
  (config_comprehension)
  (lambda)
  (list_comprehension)
  (quantifier)
  (schema_statement)
] @local.scope

(parameter
  name: (identifier) @local.definition.variable.parameter)

(for_clause
  name: (identifier) @local.definition.variable)

(quantifier
  name: (identifier) @local.definition.variable)

(identifier) @local.reference
