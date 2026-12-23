; The parameters of a mixin and of a function, where they use them

[
  (function_statement)
  (mixin_statement)
] @local.scope

(parameter
  (variable_name) @local.definition.variable.parameter)

(rest_parameter
  (variable_name) @local.definition.variable.parameter)

(variable_value) @local.reference
