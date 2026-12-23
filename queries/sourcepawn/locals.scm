; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (block)
  (enum_struct_method)
  (for_statement)
  (function_definition)
  (methodmap_method)
  (methodmap_method_constructor)
  (methodmap_method_destructor)
  (methodmap_property_method)
] @local.scope

(parameter_declaration
  name: (identifier) @local.definition.variable.parameter)

(variable_declaration_statement
  (variable_declaration
    name: (identifier) @local.definition.variable))

(variable_declaration_statement
  (dynamic_array_declaration
    name: (identifier) @local.definition.variable))

(old_variable_declaration
  name: (identifier) @local.definition.variable)

(identifier) @local.reference

[
  (call_expression
    function: (identifier) @_)
  (field_access
    field: (identifier) @_)
  (named_arg
    arg_name: (identifier) @_)
  (new_expression
    class: (identifier) @_)
  (type
    (identifier) @_)
]
