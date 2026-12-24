(binder) @local.scope

(parameters
  (name) @local.definition.variable.parameter)

(paren
  (name) @local.definition.variable.parameter
  (#has-ancestor? @local.definition.variable.parameter parameters))

(name) @local.reference
