; From nvim-treesitter (Apache-2.0).

[
  (atomic_function)
  (function)
  (lambda)
  (source_file)
] @local.scope

(parameters
  (identifier) @local.definition.variable.parameter)

(qualified_parameters
  [
    (identifier) @local.definition.variable.parameter
    (qualified_identifier
      (identifier) @local.definition.variable.parameter)
  ])

(lambda_parameters
  (identifier) @local.definition.variable.parameter)

(locals
  (identifier) @local.definition.variable)

(source_file
  (assignment_statement
    left: (identifier) @local.definition.variable
    right: (_) @_value)
  (#not-kind-eq? @_value "atomic_function" "function" "lambda"))

(identifier) @local.reference
