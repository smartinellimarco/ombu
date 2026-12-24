; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (block)
  (template)
] @local.scope

(block_params
  (identifier) @local.definition.variable.parameter)

(identifier) @local.reference

(hash_pair
  key: (identifier) @_)

(path_expression
  [
    "."
    ".#"
    "/"
  ]
  (identifier) @_)
