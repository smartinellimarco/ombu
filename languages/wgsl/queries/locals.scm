[
  (compound_statement)
  (for_statement)
  (function_declaration)
] @local.scope

(parameter
  (variable_identifier_declaration
    name: (identifier) @local.definition.variable.parameter))

(variable_statement
  (variable_declaration
    (variable_identifier_declaration
      name: (identifier) @local.definition.variable)))

(variable_statement
  (variable_identifier_declaration
    name: (identifier) @local.definition.variable))

(identifier) @local.reference

(composite_value_decomposition_expression
  accessor: (identifier) @_)

(postfix_expression
  "."
  (identifier) @_)

(type_declaration
  (identifier) @_)

(attribute
  (identifier) @_)
