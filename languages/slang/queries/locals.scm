; inherits: hlsl

[
  (accessor)
  (deinit_declaration)
  (extension_specifier)
  (function_declaration)
  (init_declaration)
  (interface_specifier)
] @local.scope

(function_declaration
  parameters: (parameter_list
    (parameter_declaration
      declarator: (identifier) @local.definition.variable.parameter)))

(accessor_parameter
  (identifier) @local.definition.variable.parameter)

(hinted_declarator
  name: (identifier) @local.definition.variable)

(generic_parameter
  name: (type_identifier) @local.definition.type.parameter)
