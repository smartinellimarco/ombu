; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (class_declaration)
  (record_declaration)
  (struct_declaration)
] @local.scope
  (#set! local.scope-inherits false))

[
  (accessor_declaration)
  (anonymous_method_expression)
  (block)
  (constructor_declaration)
  (conversion_operator_declaration)
  (destructor_declaration)
  (for_statement)
  (foreach_statement)
  (lambda_expression)
  (local_function_statement)
  (method_declaration)
  (operator_declaration)
  (query_expression)
] @local.scope

(parameter
  name: (identifier) @local.definition.variable.parameter)

(implicit_parameter) @local.definition.variable.parameter

(variable_declarator
  name: (identifier) @local.definition.variable)

((field_declaration
  (variable_declaration
    (variable_declarator
      name: (identifier) @local.definition.variable.other.member))))

(property_declaration
  name: (identifier) @local.definition.variable.other.member)

(foreach_statement
  left: (identifier) @local.definition.variable)

(declaration_expression
  name: (identifier) @local.definition.variable)

(declaration_pattern
  name: (identifier) @local.definition.variable)

(parenthesized_variable_designation
  name: (identifier) @local.definition.variable)

(from_clause
  name: (identifier) @local.definition.variable)

(type_parameter
  name: (identifier) @local.definition.type.parameter)

(identifier) @local.reference

(member_access_expression
  name: (identifier) @_)

(member_binding_expression
  name: (identifier) @_)

(argument
  name: (identifier) @_)

(invocation_expression
  function: (identifier) @_)

(qualified_name
  (identifier) @_)
