; inherits: c
; From nvim-treesitter (Apache-2.0).

[
  (foreach_instance_statement)
  (foreach_statement)
  (template_declaration)
] @local.scope

(parameter_declaration
  declarator: (reference_declarator
    (identifier) @local.definition.variable.parameter))

(type_parameter_declaration
  (type_identifier) @local.definition.type.parameter)

(type_identifier) @local.reference
