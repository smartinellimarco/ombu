; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (anonymous_function)
  (catch_block)
  (class_declaration)
  (control_structure_body)
  (for_statement)
  (function_declaration)
  (lambda_literal)
  (secondary_constructor)
  (setter)
  (when_entry)
  (when_expression)
] @local.scope

(parameter
  (simple_identifier) @local.definition.variable.parameter)

(parameter_with_optional_type
  (simple_identifier) @local.definition.variable.parameter)

(catch_block
  (simple_identifier) @local.definition.variable.parameter)

(variable_declaration
  (simple_identifier) @local.definition.variable)

(class_body
  (property_declaration
    (variable_declaration
      (simple_identifier) @local.definition.variable.other.member)))

(class_parameter
  (simple_identifier) @local.definition.variable.other.member)

(lambda_parameters
  (variable_declaration
    (simple_identifier) @local.definition.variable.parameter))

(type_parameter
  (type_identifier) @local.definition.type.parameter)

[
  (interpolated_identifier)
  (simple_identifier)
  (type_identifier)
] @local.reference

(navigation_suffix
  (simple_identifier) @_)

(call_expression
  .
  (simple_identifier) @_)

(value_argument
  .
  (simple_identifier) @_
  .
  "=")

(identifier
  (simple_identifier) @_)
