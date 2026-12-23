; From Helix (MPL-2.0).

[
  (constructor_declaration)
  (creation_method_declaration)
  (destructor_declaration)
  (lambda_expression)
  (local_function_declaration)
  (method_declaration)
  (block)
  (for_statement)
  (foreach_statement)
] @local.scope

[
  (lambda_expression
    (identifier) @local.definition.variable.parameter)
  (parameter
    (identifier) @local.definition.variable.parameter)
]

(foreach_statement
  .
  (type)
  .
  (identifier) @local.definition.variable)

(local_declaration
  (assignment
    .
    (identifier) @local.definition.variable))

(identifier) @local.reference

[
  (member_access_expression
    (_)
    .
    (identifier) @_)
  (type
    (symbol
      (identifier) @_))
  (attribute_argument
    (identifier) @_)
  (member_initializer
    .
    (identifier) @_)
]
