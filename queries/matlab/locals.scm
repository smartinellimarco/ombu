; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (function_definition)
  (lambda)
] @local.scope

(function_arguments
  (identifier) @local.definition.variable.parameter)

(lambda
  (arguments
    (identifier) @local.definition.variable.parameter))

(function_definition
  (block
    (assignment
      left: (identifier) @local.definition.variable)))

(function_output
  (identifier) @local.definition.variable)

(multioutput_variable
  (identifier) @local.definition.variable)

(iterator
  .
  (identifier) @local.definition.variable)

(global_operator
  (identifier) @local.definition.variable)

(persistent_operator
  (identifier) @local.definition.variable)

(catch_clause
  (identifier) @local.definition.variable)

(identifier) @local.reference

(field_expression
  field: (identifier) @_)

(field_expression
  field: (function_call
    name: (identifier) @_))

(handle_operator
  (identifier) @_)
