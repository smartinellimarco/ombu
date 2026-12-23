; From nvim-treesitter (Apache-2.0).

[
  (anonymous_function)
  (bind)
  (field)
  (forloop)
  (local_bind)
  (object)
  (objforloop)
] @local.scope

(param
  identifier: (id) @local.definition.variable.parameter)

(forspec
  "for"
  .
  (id) @local.definition.variable)

((bind
  function: (id) @local.definition.function)
  (#set! local.scope "parent"))

((bind
  !function
  .
  (id) @local.definition.variable)
  (#set! local.scope "parent"))

(id) @local.reference

[
  (fieldname
    (id) @_)
  (fieldaccess
    last: (id) @_)
  (fieldaccess_super
    (id) @_)
  (named_argument
    .
    (id) @_)
]
