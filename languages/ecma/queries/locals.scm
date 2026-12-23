; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Scopes

[
  (arrow_function)
  (catch_clause)
  (class_body)
  (for_in_statement)
  (for_statement)
  (function_declaration)
  (function_expression)
  (generator_function)
  (generator_function_declaration)
  (method_definition)
  (statement_block)
  (switch_body)
] @local.scope

; Definitions. A name in capitals says what it is by itself.

((variable_declarator
  name: (identifier) @local.definition.variable)
  (#not-match? @local.definition.variable "^[A-Z]"))

(variable_declarator
  name: (identifier) @local.definition.function
  value: [
    (arrow_function)
    (function_expression)
    (generator_function)
  ])

((function_declaration
  name: (identifier) @local.definition.function)
  (#set! local.scope "parent"))

((generator_function_declaration
  name: (identifier) @local.definition.function)
  (#set! local.scope "parent"))

(namespace_import
  (identifier) @local.definition.namespace)

(for_in_statement
  left: (identifier) @local.definition.variable)

(catch_clause
  parameter: (identifier) @local.definition.variable)

([
  (array_pattern
    (identifier) @local.definition.variable)
  (assignment_pattern
    left: (identifier) @local.definition.variable)
  (object_assignment_pattern
    left: (shorthand_property_identifier_pattern) @local.definition.variable)
  (object_pattern
    (shorthand_property_identifier_pattern) @local.definition.variable)
  (pair_pattern
    value: (identifier) @local.definition.variable)
  (rest_pattern
    (identifier) @local.definition.variable)
]
  (#not-match? @local.definition.variable "^[A-Z]")
  (#not-has-ancestor? @local.definition.variable "formal_parameters"))

([
  (array_pattern
    (identifier) @local.definition.variable.parameter)
  (assignment_pattern
    left: (identifier) @local.definition.variable.parameter)
  (object_assignment_pattern
    left: (shorthand_property_identifier_pattern) @local.definition.variable.parameter)
  (object_pattern
    (shorthand_property_identifier_pattern) @local.definition.variable.parameter)
  (pair_pattern
    value: (identifier) @local.definition.variable.parameter)
  (rest_pattern
    (identifier) @local.definition.variable.parameter)
]
  (#has-ancestor? @local.definition.variable.parameter "formal_parameters"))

(arrow_function
  parameter: (identifier) @local.definition.variable.parameter)

; References. What is called is a function, whatever holds it.

(identifier) @local.reference

(call_expression
  function: (identifier) @_)

(new_expression
  constructor: (identifier) @_)

(decorator
  (identifier) @_)
