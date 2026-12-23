; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (block)
  (case)
  (closure)
  (external_function)
  (method)
] @local.scope

(argument
  name: _ @local.definition.variable.parameter)

(identifier_pattern
  name: _ @local.definition.variable)

(identifier) @local.reference

(path
  (identifier) @_)

(named_argument
  name: _ @_)
