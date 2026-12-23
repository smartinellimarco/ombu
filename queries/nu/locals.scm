[
  (block)
  (ctrl_for)
  (decl_def)
  (val_closure)
] @local.scope

(parameter
  param_name: (identifier) @local.definition.variable.parameter)

(param_opt
  name: (identifier) @local.definition.variable.parameter)

(param_rest
  name: (identifier) @local.definition.variable.parameter)

(stmt_let
  (identifier) @local.definition.variable)

(stmt_mut
  (identifier) @local.definition.variable)

(stmt_const
  (identifier) @local.definition.constant)

(ctrl_for
  (identifier) @local.definition.variable)

(val_variable
  name: (identifier) @local.reference)
