; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (block)
  (catch_clause)
  (for_statement)
  (function_body)
  (function_expression)
  (lambda_expression)
  (class_body)
] @local.scope

(formal_parameter
  name: (identifier) @local.definition.variable.parameter)

(catch_parameters
  (identifier) @local.definition.variable.parameter)

(initialized_variable_definition
  name: (identifier) @local.definition.variable)

(initialized_identifier
  (identifier) @local.definition.variable)

(for_loop_parts
  name: (identifier) @local.definition.variable)

(declaration
  (initialized_identifier_list
    (initialized_identifier
      (identifier) @local.definition.variable.other.member)))

(static_final_declaration
  (identifier) @local.definition.variable.other.member)

(type_parameter
  .
  (type_identifier) @local.definition.type.parameter)

[
  (identifier)
  (identifier_dollar_escaped)
  (type_identifier)
] @local.reference

(unconditional_assignable_selector
  (identifier) @_)

(conditional_assignable_selector
  (identifier) @_)

(cascade_selector
  (identifier) @_)

(label
  (identifier) @_)

((identifier) @_
  .
  (selector
    .
    (argument_part)))
