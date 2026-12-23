[
  (class_definition)
  (defined_resource_type)
  (function_declaration)
  (lambda)
] @local.scope

(parameter
  name: (variable
    (identifier) @local.definition.variable.parameter))

(assignment
  left: (variable
    (identifier) @local.definition.variable))

(assignment
  left: (array
    (variable
      (identifier) @local.definition.variable)))

(variable
  (identifier) @local.reference)

(interpolation
  (identifier) @local.reference)

(interpolation
  (access_expression
    .
    (identifier) @local.reference))
