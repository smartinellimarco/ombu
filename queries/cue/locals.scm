; From nvim-treesitter (Apache-2.0).

[
  (comprehension)
  (function)
] @local.scope

(parameter
  name: (identifier) @local.definition.variable.parameter)

(identifier) @local.reference

(selector_expression
  (_)
  .
  "."
  .
  (identifier) @_)

(field
  (label
    (identifier) @_))
