; From Helix (MPL-2.0).

[
  (arrow_function)
  (catch_clause)
  (component_declaration)
  (for_in_statement)
  (for_of_statement)
  (for_statement)
  (fragment_declaration)
  (function_declaration)
  (function_expression)
  (method_definition)
  (statement_block)
] @local.scope

[
  (required_parameter
    pattern: (identifier) @local.definition.variable.parameter)
  (rest_parameter
    (identifier) @local.definition.variable.parameter)
  (arrow_function
    parameter: (identifier) @local.definition.variable.parameter)
  (catch_clause
    parameter: (identifier) @local.definition.variable.parameter)
]

(required_parameter
  pattern: (object_pattern
    [
      (shorthand_property_identifier_pattern)
      (rest_pattern
        (identifier))
    ] @local.definition.variable.parameter))

(variable_declarator
  name: (identifier) @local.definition.variable)

(identifier) @local.reference

[
  (call_expression
    function: (identifier) @_)
  (variable_declarator
    name: (identifier) @_
    (initializer
      [
        (arrow_function)
        (function_expression)
      ]))
  (jsx_element_name
    (identifier) @_)
  (jsx_non_namespaced_element_name
    (identifier) @_)
  (jsx_attribute
    name: (identifier) @_)
  (type
    (identifier) @_)
]
