[
  (class_definition)
  (defined_resource_type)
  (function_declaration)
  (iterator_statement)
  (lambda)
] @local.scope

[
  (parameter
    (variable
      (identifier) @local.definition.variable.parameter))
  (lambda
    (variable
      (identifier) @local.definition.variable.parameter))
]

(assignment
  .
  (variable
    (identifier) @local.definition.variable))

(variable
  (identifier) @local.reference)

(interpolation
  (identifier) @local.reference)
