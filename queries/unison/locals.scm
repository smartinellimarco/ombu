[
  (literal_function)
  (pattern_case)
  (term_definition)
] @local.scope

(term_definition
  param: (regular_identifier) @local.definition.variable.parameter)

(literal_function
  .
  (regular_identifier)+ @local.definition.variable.parameter
  .
  "->")

(regular_identifier) @local.reference

(_
  (path)
  .
  (regular_identifier) @_)
