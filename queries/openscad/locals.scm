; From Helix (MPL-2.0).

[
  (assign_block)
  (for_block)
  (function_item)
  (function_lit)
  (intersection_for_block)
  (let_block)
  (let_expression)
  (list_comprehension)
  (module_item)
] @local.scope

[
  (parameter
    (identifier) @local.definition.variable.parameter)
  (parameter
    (assignment
      name: (identifier) @local.definition.variable.parameter))
]

(assignments
  (assignment
    name: (identifier) @local.definition.variable))

(identifier) @local.reference

[
  (arguments
    (assignment
      name: (identifier) @_))
  (dot_index_expression
    index: (identifier) @_)
  (function_call
    name: (identifier) @_)
  (module_call
    name: (identifier) @_)
]
