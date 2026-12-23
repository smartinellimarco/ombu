; From nvim-treesitter (Apache-2.0).

[
  (class)
  (multiclass)
  (foreach)
  (block)
] @local.scope

(template_arg
  (identifier) @local.definition.variable.parameter)

(foreach_iterator
  .
  (identifier) @local.definition.variable)

(identifier) @local.reference

[
  (instruction
    (identifier) @_)
  (let_instruction
    (identifier) @_)
  (let_item
    (identifier) @_)
  (parent_class_list
    (identifier) @_)
  (value_suffix
    (identifier) @_)
]
