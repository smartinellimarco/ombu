; From Helix (MPL-2.0).

((method_def) @local.scope
  (#set! local.scope-inherits false))

((fun_def) @local.scope
  (#set! local.scope-inherits false))

(block) @local.scope

(param
  name: (identifier) @local.definition.variable.parameter)

(splat_param
  name: (identifier) @local.definition.variable.parameter)

(double_splat_param
  name: (identifier) @local.definition.variable.parameter)

(block_param
  name: (identifier) @local.definition.variable.parameter)

(assign
  lhs: (identifier) @local.definition.variable)

(rescue
  variable: (identifier) @local.definition.variable)

(identifier) @local.reference

(call
  method: (identifier) @_)

(named_expr
  name: (identifier) @_)
