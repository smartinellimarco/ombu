; From nvim-treesitter (Apache-2.0).

[
  (class_definition)
  (constructor_definition)
  (for_statement)
  (function_definition)
  (lambda)
  (pattern_section)
  (set_body)
] @local.scope

(parameters
  (identifier) @local.definition.variable.parameter)

(typed_parameter
  .
  (identifier) @local.definition.variable.parameter)

(default_parameter
  .
  (identifier) @local.definition.variable.parameter)

(typed_default_parameter
  .
  (identifier) @local.definition.variable.parameter)

(body
  (variable_statement
    name: (name) @local.definition.variable))

(for_statement
  left: (identifier) @local.definition.variable)

(pattern_binding
  (identifier) @local.definition.variable)

(identifier) @local.reference

(attribute
  (_)
  (identifier) @_)

(call
  .
  (identifier) @_)

(attribute_call
  .
  (identifier) @_)

(pair
  left: (identifier) @_)

(type
  (identifier) @_)

(annotation
  (identifier) @_)
