; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(function_block) @local.scope

(argument
  name: (identifier) @local.definition.variable.parameter)

(identifier) @local.reference

[
  (function_call
    name: (identifier) @_)
  (named_argument
    name: (identifier) @_)
]
