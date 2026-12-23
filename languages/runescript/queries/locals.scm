(script) @local.scope

(parameter
  (local_variable
    name: (identifier) @local.definition.variable.parameter))

(declaration_statement
  (local_variable
    name: (identifier) @local.definition.variable))

(declaration_variable
  (identifier) @local.definition.variable)

(local_variable
  name: (identifier) @local.reference)

(local_array_variable
  name: (identifier) @local.reference)
