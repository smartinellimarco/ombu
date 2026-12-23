(function) @local.scope

(parameters
  name: (identifier) @local.definition.variable.parameter)

(locals
  name: (identifier) @local.definition.variable)

((opcode) @_op
  .
  (identifier) @local.reference
  (#match? @_op "^local[.]"))
