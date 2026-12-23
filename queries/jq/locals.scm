; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (funcdef)
  (program)
] @local.scope

(funcdef
  .
  (identifier) @local.definition.function
  (#set! local.scope "parent"))

[
  (funcdefargs
    (identifier) @local.definition.variable.parameter)
  (funcdefargs
    (variable) @local.definition.variable.parameter)
]

[
  (funcname)
  (variable)
] @local.reference
