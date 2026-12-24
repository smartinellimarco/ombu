; inherits: java

[
  (function_declaration)
  (query_declaration)
  (rule_declaration)
] @local.scope

(fact_pattern
  name: (identifier) @local.definition.variable)

(binding
  name: (identifier) @local.definition.variable)

(parameter
  name: (identifier) @local.definition.variable.parameter)

(path_step
  name: (identifier) @_)
