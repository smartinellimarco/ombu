; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (block)
  (for_expression)
  (function)
  (switch_match)
] @local.scope

(parameter
  (value_identifier) @local.definition.variable.parameter)

(parameter
  (labeled_parameter
    (value_identifier) @local.definition.variable.parameter))

(function
  parameter: (value_identifier) @local.definition.variable.parameter)

(let_binding
  pattern: (value_identifier) @local.definition.variable)

(for_expression
  pattern: (value_identifier) @local.definition.variable)

(record_rest
  (value_identifier) @local.definition.variable .)

(let_binding
  pattern: (value_identifier) @local.definition.function
  body: (function))

(value_identifier) @local.reference

(call_expression
  function: (value_identifier) @_)

(labeled_argument
  label: (value_identifier) @_)
