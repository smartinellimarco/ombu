[
  (compound_statement)
  (for_statement)
  (function_definition)
] @local.scope

(parameter_declaration
  declarator: (identifier) @local.definition.variable.parameter)

(parameter_declaration
  declarator: (array_declarator
    declarator: (identifier) @local.definition.variable.parameter))

(variable_declaration
  (identifier) @local.definition.variable)

(variable_declaration
  (array_declarator
    declarator: (identifier) @local.definition.variable))

(variable_declaration
  (init_declarator
    declarator: (identifier) @local.definition.variable))

(variable_declaration
  (init_declarator
    declarator: (array_declarator
      declarator: (identifier) @local.definition.variable)))

(const_declaration
  (init_declarator
    declarator: (identifier) @local.definition.constant))

(const_declaration
  (init_declarator
    declarator: (array_declarator
      declarator: (identifier) @local.definition.constant)))

(identifier) @local.reference

(call_expression
  function: (identifier) @_)

(field_expression
  field: (identifier) @_)

(method_expression
  method: (identifier) @_)

(field_definition
  declarator: (identifier) @_)

(type_hint
  (identifier) @_)
