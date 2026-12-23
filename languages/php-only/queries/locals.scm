; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (anonymous_function)
  (class_declaration)
  (function_definition)
  (method_declaration)
] @local.scope
  (#set! local.scope-inherits false))

(arrow_function) @local.scope

(simple_parameter
  name: (variable_name) @local.definition.variable.parameter)

(variadic_parameter
  name: (variable_name) @local.definition.variable.parameter)

(property_promotion_parameter
  name: (variable_name) @local.definition.variable.parameter)

(anonymous_function_use_clause
  (variable_name) @local.definition.variable)

(variable_name) @local.reference

(scoped_property_access_expression
  name: (variable_name) @_)

(function_call_expression
  function: (variable_name) @_)
