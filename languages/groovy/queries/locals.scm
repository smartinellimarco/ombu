([
  (class_body)
  (enum_body)
] @local.scope
  (#set! local.scope-inherits false))

[
  (block)
  (catch_clause)
  (closure)
  (constructor_declaration)
  (for_statement)
  (lambda_expression)
  (method_declaration)
  (record_declaration)
] @local.scope

(parameter
  name: (identifier) @local.definition.variable.parameter)

(lambda_expression
  parameters: (identifier) @local.definition.variable.parameter)

(catch_clause
  name: (identifier) @local.definition.variable.parameter)

(variable
  name: (identifier) @local.definition.variable)

(class_body
  (variable_declaration
    (variable
      name: (identifier) @local.definition.variable.other.member)))

(enum_body
  (variable_declaration
    (variable
      name: (identifier) @local.definition.variable.other.member)))

(type_pattern
  name: (identifier) @local.definition.variable)

(variables
  name: (identifier) @local.definition.variable)

(for_statement
  name: (identifier) @local.definition.variable)

(type_parameter
  name: (type_identifier) @local.definition.type.parameter)

[
  (identifier)
  (type_identifier)
] @local.reference

(member_expression
  member: (identifier) @_)

(call_expression
  function: (identifier) @_)

(command_expression
  function: (identifier) @_)

(entry
  key: (identifier) @_)

(qualified_name
  (identifier) @_)

(annotation
  (arguments
    (assignment_expression
      left: (identifier) @_)))

(labeled_statement
  label: (identifier) @_)
