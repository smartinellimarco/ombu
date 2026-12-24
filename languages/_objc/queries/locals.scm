[
  (block_literal)
  (method_declaration)
  (method_definition)
] @local.scope

(method_parameter
  name: (identifier) @local.definition.variable.parameter)

(method_definition
  (identifier) @_)

(method_identifier
  (identifier) @_)

(message_expression
  method: (identifier) @_)

(property_attribute
  (identifier) @_)
