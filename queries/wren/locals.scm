; From Helix (MPL-2.0).

[
  (block)
  (call_body)
  (constructor)
  (getter_definition)
  (infix_operator_definition)
  (method_definition)
  (prefix_operator_definition)
  (setter_definition)
  (static_method_definition)
  (subscript_operator_definition)
  (subscript_setter_definition)
] @local.scope

(parameter) @local.definition.variable.parameter

(call_body
  .
  (parameter_list
    (name) @local.definition.variable.parameter))

(variable_definition
  name: (name) @local.definition.variable)

(for_statement
  loop_variable: (name) @local.definition.variable)

(name) @local.reference

[
  (call_expression
    function: (name) @_)
  (index_expression
    (_)
    .
    (name) @_)
]
