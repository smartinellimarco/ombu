; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (alternative)
  (function)
  (lambda)
  (let_in)
  (do)
  (proc)
] @local.scope

(patterns
  (pattern/variable) @local.definition.variable.parameter)

(pattern/variable) @local.definition.variable

(local_binds
  (decl/bind
    name: (variable) @local.definition.variable))

(local_binds
  (decl/function
    name: (variable) @local.definition.function
    (#set! local.scope "parent")))

(expression/variable) @local.reference

(apply
  .
  (expression/variable) @_)
