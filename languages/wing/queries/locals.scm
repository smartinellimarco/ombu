; From nvim-treesitter (Apache-2.0).

[
  (block)
  (closure)
  (else_if_let_block)
  (for_in_loop)
  (if_let_statement)
  (initializer)
  (method_definition)
] @local.scope

(parameter_definition
  name: (identifier) @local.definition.variable.parameter)

(variable_definition_statement
  name: (identifier) @local.definition.variable)

(for_in_loop
  iterator: (identifier) @local.definition.variable)

(if_let_statement
  name: (identifier) @local.definition.variable)

(else_if_let_block
  name: (identifier) @local.definition.variable)

(try_catch_statement
  exception_identifier: (identifier) @local.definition.variable)

(try_catch_statement
  parenthesized_exception_identifier: (parenthesized_identifier
    (identifier) @local.definition.variable))

(import_statement
  module_name: (identifier) @local.definition.namespace)

(import_statement
  alias: (identifier) @local.definition.namespace)

(reference_identifier) @local.reference

(call
  caller: (reference
    (reference_identifier) @_))
