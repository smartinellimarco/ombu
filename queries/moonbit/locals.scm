; From Helix (MPL-2.0).

[
  (anonymous_lambda_expression)
  (arrow_function_expression)
  (block_expression)
  (case_clause)
  (for_expression)
  (for_in_expression)
  (function_definition)
  (impl_definition)
  (named_lambda_expression)
] @local.scope

[
  (positional_parameter
    (lowercase_identifier) @local.definition.variable.parameter)
  (labelled_parameter
    (label
      (lowercase_identifier) @local.definition.variable.parameter))
  (optional_parameter
    (optional_label
      (lowercase_identifier) @local.definition.variable.parameter))
  (optional_parameter_with_default
    (_
      (lowercase_identifier) @local.definition.variable.parameter))
]

[
  (let_expression
    .
    (lowercase_identifier) @local.definition.variable)
  (let_mut_expression
    (lowercase_identifier) @local.definition.variable)
  (for_binder
    .
    (lowercase_identifier) @local.definition.variable)
  (for_in_expression
    "for"
    (lowercase_identifier) @local.definition.variable
    "in")
]

[
  (tuple_pattern
    (lowercase_identifier) @local.definition.variable)
  (array_pattern
    (array_sub_pattern
      (lowercase_identifier) @local.definition.variable))
  (constructor_pattern_argument
    (lowercase_identifier) @local.definition.variable
    .)
  (case_clause
    .
    (lowercase_identifier) @local.definition.variable)
]

(qualified_identifier
  (lowercase_identifier) @local.reference)

(apply_expression
  (qualified_identifier
    (lowercase_identifier) @_))
