; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (block)
  (catch_expression)
  (for_expression)
  (for_statement)
  (function_declaration)
  (if_expression)
  (if_statement)
  (switch_case)
  (while_expression)
  (while_statement)
] @local.scope

(parameter
  name: (identifier) @local.definition.variable.parameter)

(payload
  (identifier) @local.definition.variable.parameter)

(block
  (variable_declaration
    .
    [
      "const"
      "var"
    ]
    .
    (identifier) @local.definition.variable))

(identifier) @local.reference

(field_expression
  member: (identifier) @_)

(call_expression
  function: (identifier) @_)

(container_field
  name: (identifier) @_)

(field_initializer
  .
  "."
  .
  (identifier) @_)

(break_label
  (identifier) @_)

(block_label
  (identifier) @_)

(error_type
  (identifier) @_)
