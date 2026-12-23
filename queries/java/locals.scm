; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (class_body)
  (enum_body)
  (interface_body)
] @local.scope
  (#set! local.scope-inherits false))

[
  (block)
  (catch_clause)
  (compact_constructor_declaration)
  (constructor_declaration)
  (enhanced_for_statement)
  (for_statement)
  (lambda_expression)
  (method_declaration)
  (try_with_resources_statement)
] @local.scope

(formal_parameter
  name: (identifier) @local.definition.variable.parameter)

(spread_parameter
  (variable_declarator
    name: (identifier) @local.definition.variable.parameter))

(catch_formal_parameter
  name: (identifier) @local.definition.variable.parameter)

(inferred_parameters
  (identifier) @local.definition.variable.parameter)

(lambda_expression
  parameters: (identifier) @local.definition.variable.parameter)

(local_variable_declaration
  declarator: (variable_declarator
    name: (identifier) @local.definition.variable))

(enhanced_for_statement
  name: (identifier) @local.definition.variable)

(resource
  name: (identifier) @local.definition.variable)

(field_declaration
  declarator: (variable_declarator
    name: (identifier) @local.definition.variable.other.member))

(type_parameter
  (type_identifier) @local.definition.type.parameter)

[
  (identifier)
  (type_identifier)
] @local.reference

(method_invocation
  name: (identifier) @_)

(field_access
  field: (identifier) @_)

(scoped_identifier
  (identifier) @_)

(method_reference
  "::"
  (identifier) @_)

(element_value_pair
  key: (identifier) @_)
