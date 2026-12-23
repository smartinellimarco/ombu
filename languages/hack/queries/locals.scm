([
  (anonymous_function_expression)
  (class_declaration)
  (function_declaration)
  (interface_declaration)
  (trait_declaration)
] @local.scope
  (#set! local.scope-inherits false))

[
  (alias_declaration)
  (lambda_expression)
  (method_declaration)
] @local.scope

(parameter
  name: (variable) @local.definition.variable.parameter)

(anonymous_function_expression
  (use_clause
    (variable) @local.definition.variable))

(type_parameter
  name: (identifier) @local.definition.type.parameter)

(variable) @local.reference

(type_specifier
  (qualified_identifier
    .
    (identifier) @local.reference
    .))

(scoped_identifier
  "::"
  (variable) @_)

(property_declarator
  name: (variable) @_)

(call_expression
  function: (variable) @_)
