; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (block_statement)
  (bus_definition)
  (for_statement)
  (function_definition)
  (template_definition)
] @local.scope

(parameter
  name: (identifier) @local.definition.variable.parameter)

(template_definition
  (parameter_list
    (parameter
      name: (identifier) @local.definition.constant)))

(bus_definition
  (parameter_list
    (parameter
      name: (identifier) @local.definition.constant)))

(variable_declaration_statement
  name: (identifier) @local.definition.variable)

(variable_declaration_statement
  (name_list
    name: (identifier) @local.definition.variable))

(identifier) @local.reference

(call_expression
  .
  (identifier) @_)
