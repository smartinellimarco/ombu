; From Helix (MPL-2.0).

[
  (block_statement)
  (for_statement)
  (macro_statement)
] @local.scope

(parameter_list
  (identifier) @local.definition.variable.parameter)

(optional_parameter
  name: (identifier) @local.definition.variable.parameter)

(for_statement
  left: (identifier) @local.definition.variable)

(assignment_expression
  left: (identifier) @local.definition.variable)

(identifier) @local.reference

(member_expression
  property: (identifier) @_)

(keyword_argument
  name: (identifier) @_)

[
  (call_expression
    (identifier) @_)
  (filter_expression
    filter: (identifier) @_)
  (filter_statement
    filter: (identifier) @_)
  (test_expression
    test: (identifier) @_)
]

[
  (block_statement
    (identifier) @_)
  (import_statement
    (identifier) @_)
  (macro_statement
    (identifier) @_)
]
