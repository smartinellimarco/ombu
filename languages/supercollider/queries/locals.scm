; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (function)
  (generator)
] @local.scope

(parameter
  name: (identifier) @local.definition.variable.parameter)

(rest_parameter
  (identifier) @local.definition.variable.parameter)

(clause
  name: (identifier) @local.definition.variable)

(variable
  name: (identifier) @local.definition.variable)

(identifier) @local.reference

(call_expression
  function: (identifier) @_)

(call_expression
  method: (identifier) @_)
