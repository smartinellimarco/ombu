; From Helix (MPL-2.0).

[
  (block_statement)
  (constructor_definition)
  (fallback_receive_definition)
  (for_statement)
  (function_definition)
  (modifier_definition)
  (yul_block)
  (yul_function_definition)
] @local.scope

(parameter
  name: (identifier) @local.definition.variable.parameter)

(variable_declaration
  name: (identifier) @local.definition.variable)

(yul_variable_declaration
  left: (yul_identifier) @local.definition.variable)

(identifier) @local.reference

(member_expression
  property: (identifier) @_)

(call_struct_argument
  name: (identifier) @_)

(struct_field_assignment
  name: (identifier) @_)
