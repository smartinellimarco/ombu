[
  (block)
  (for_loop)
  (function_definition)
  (main_block)
] @local.scope

(function_parameter_list_item
  name: (variable) @local.definition.variable.parameter)

(main_block
  args: (variable) @local.definition.variable.parameter)

[
  (variable_init
    name: (variable) @local.definition.variable)
  (for_loop
    (variable) @local.definition.variable)
]

(variable) @local.reference

(function_call
  name: (variable) @_)
