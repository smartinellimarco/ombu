; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (asm_function)
  (bounced_function)
  (external_function)
  (global_function)
  (init_function)
  (receive_function)
  (storage_function)
  (block_statement)
  (catch_clause)
  (foreach_statement)
] @local.scope

(parameter
  name: (identifier) @local.definition.variable.parameter)

(asm_arrangement_args
  (identifier) @_)

(let_statement
  name: (identifier) @local.definition.variable)

(destruct_bind
  bind: (identifier) @local.definition.variable)

(catch_clause
  name: (identifier) @local.definition.variable)

(foreach_statement
  key: (identifier) @local.definition.variable
  value: (identifier) @local.definition.variable)

(global_constant
  name: (identifier) @local.definition.constant)

(identifier) @local.reference

(field
  name: (identifier) @_)

(field_access_expression
  name: (identifier) @_)

(storage_variable
  name: (identifier) @_)

(storage_constant
  name: (identifier) @_)

(instance_argument
  name: (identifier) @_
  value: (_))

(destruct_bind
  name: (identifier) @_
  bind: (_))

(static_call_expression
  name: (identifier) @_)

(method_call_expression
  name: (identifier) @_)

(instance_expression
  name: (identifier) @_)

(tlb_serialization
  type: (identifier) @_)
