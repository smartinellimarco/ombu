[
  (block)
  (function_definition)
  (lambda_expression)
  (macro_function_definition)
  (match_arm)
  (struct_definition)
  (enum_definition)
  (native_function_definition)
] @local.scope

(constant
  name: (constant_identifier) @local.definition.constant)

(function_parameter
  name: (variable_identifier) @local.definition.variable.parameter)

(lambda_bindings
  (bind_var
    (variable_identifier) @local.definition.variable.parameter))

(let_statement
  (bind_list
    (bind_var
      (variable_identifier) @local.definition.variable)))

(bind_field
  (bind_var
    (variable_identifier) @local.definition.variable))

(type_parameter
  (type_parameter_identifier) @local.definition.type.parameter)

(name_expression
  access: (module_access
    .
    member: (identifier) @local.reference))

(apply_type
  (module_access
    .
    member: (identifier) @local.reference))

(dot_expression
  access: (name_expression
    (module_access
      member: (identifier) @_)))
