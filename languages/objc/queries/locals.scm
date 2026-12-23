; inherits: c

[
  (block_literal)
  (method_definition)
] @local.scope

(method_parameter
  (identifier) @local.definition.variable.parameter)

(method_definition
  (identifier) @_)

(message_expression
  method: (identifier) @_)

(property_attribute
  (identifier) @_)
