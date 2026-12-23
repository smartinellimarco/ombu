; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (funcdef)
  (program)
] @local.scope

(funcdef
  name: (identifier) @local.definition.function
  (#set! local.scope "parent"))

[
  (funcdefargs
    (identifier) @local.definition.variable.parameter)
  (funcdefargs
    (variable) @local.definition.variable.parameter)
]

(binding
  (variable) @local.definition.variable)

(arraypatterns
  (variable) @local.definition.variable)

(objectpattern
  (variable) @local.definition.variable)

[
  (funcname)
  (variable)
] @local.reference
