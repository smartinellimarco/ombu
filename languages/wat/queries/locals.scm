(module_field_func) @local.scope

(func_type_params_one
  (identifier) @local.definition.variable.parameter)

(func_locals_one
  (identifier) @local.definition.variable)

((instr_plain
  (op_index) @_op
  (index
    (identifier) @local.reference))
  (#match? @_op "^local[.]"))
