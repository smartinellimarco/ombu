[
  (block)
  (constructor_declaration)
  (for_statement)
  (function_declaration)
  (struct_declaration)
] @local.scope

(parameter
  name: (identifier) @local.definition.variable.parameter)

(constant_parameter
  name: (identifier) @local.definition.constant)

(constant_declaration
  name: (identifier) @local.definition.constant)

(let_statement
  pattern: (identifier) @local.definition.variable)

(tuple_pattern
  (identifier) @local.definition.variable)

(for_statement
  name: (identifier) @local.definition.variable)

(identifier) @local.reference

(call_expression
  function: [
    (generic_path
      path: (identifier) @_)
    (identifier) @_
  ])

(dynamic_expression
  name: (identifier) @_)

(field_initializer
  name: (identifier) @_)

(scoped_identifier
  (identifier) @_)
