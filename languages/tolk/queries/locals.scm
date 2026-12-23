[
  (block_statement)
  (function_declaration)
  (get_method_declaration)
  (match_arm)
  (method_declaration)
  (try_catch_statement)
] @local.scope

(parameter_declaration
  name: (identifier) @local.definition.variable.parameter)

(var_declaration
  name: (identifier) @local.definition.variable)

([
  (catch_clause
    catch_var1: (identifier) @local.definition.variable)
  (catch_clause
    catch_var2: (identifier) @local.definition.variable)
]
  (#not-eq? @local.definition.variable "_"))

(type_parameter
  name: (identifier) @local.definition.type.parameter)

[
  (identifier)
  (type_identifier)
] @local.reference

[
  (dot_access
    field: (identifier) @_)
  (function_call
    callee: (identifier) @_)
  (instance_argument
    name: (identifier) @_)
]
