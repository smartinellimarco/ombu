[
  (literal_function)
  (pattern_case)
  (term_definition)
] @local.scope

(term_definition
  param: (regular_identifier) @local.definition.variable.parameter)

(literal_function
  (regular_identifier) @local.definition.variable.parameter
  "->")

(regular_identifier) @local.reference

; What has a path, and what is called
(_
  (path)
  .
  (regular_identifier) @_)

(function_application
  .
  (regular_identifier) @_)

[
  (bang
    (regular_identifier) @_)
  (field_name
    (regular_identifier) @_)
  (force
    (regular_identifier) @_)
  (infix_name
    (regular_identifier) @_)
]
