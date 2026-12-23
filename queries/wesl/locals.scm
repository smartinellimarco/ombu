; From Helix (MPL-2.0).

[
  (compound_statement)
  (for_statement)
  (function_decl)
] @local.scope

(param
  name: (identifier) @local.definition.variable.parameter)

(variable_or_value_statement
  name: (identifier) @local.definition.variable)

(variable_or_value_statement
  (variable_decl
    name: (identifier) @local.definition.variable))

(identifier) @local.reference

[
  (attribute
    name: (identifier) @_)
  (named_component_expression
    component: (identifier) @_)
  (type_specifier
    (identifier) @_)
]
