; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (block_statement)
  (element_node)
] @local.scope

(block_params
  (identifier) @local.definition.variable.parameter)

(identifier) @local.reference

[
  (path_expression
    (_)
    (identifier) @_)
  (hash_pair
    key: (identifier) @_)
  (helper_invocation
    helper: (identifier) @_)
]
