[
  (block_statement)
  (function_definition)
] @local.scope

(parameter) @local.definition.variable.parameter

(variable_declaration
  variable: (identifier) @local.definition.variable)

(global_var_declarations
  name: (identifier) @local.definition.variable)

(const_var_declarations
  name: (identifier) @local.definition.constant)

(identifier) @local.reference

(function_application
  function: (identifier) @_)

(method_call
  method_name: (identifier) @_)
