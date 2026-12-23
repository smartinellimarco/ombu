; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (function)
  (module)
] @local.scope

[
  (arg
    (identifier) @local.definition.variable.parameter)
  (arg
    (variable
      (identifier) @local.definition.variable.parameter))
]

(identifier) @local.reference

[
  (lookup
    (identifier) @_)
  (entry_block
    key: (identifier) @_)
  (entry_inline
    key: (identifier) @_)
  (call
    function: (identifier) @_)
]
