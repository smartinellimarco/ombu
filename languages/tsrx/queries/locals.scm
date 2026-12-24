; Scopes

[
  (arrow_function)
  (catch_clause)
  (class_body)
  (class_declaration)
  (class_expression)
  (component_declaration)
  (conditional_type)
  (constructor_type)
  (for_in_statement)
  (for_of_statement)
  (for_statement)
  (fragment_declaration)
  (function_declaration)
  (function_expression)
  (function_signature)
  (function_type)
  (index_signature)
  (interface_declaration)
  (jsx_catch_clause)
  (jsx_for_expression)
  (jsx_statement_container)
  (jsx_template_block)
  (method_definition)
  (method_signature)
  (statement_block)
  (switch_body)
  (type_alias_declaration)
] @local.scope

; Definitions. A name in capitals says what it is by itself.

((variable_declarator
  name: (identifier) @local.definition.variable)
  (#not-match? @local.definition.variable "^[A-Z]"))

(variable_declarator
  name: (identifier) @local.definition.function
  (initializer
    [
      (arrow_function)
      (function_expression)
    ]))

((function_declaration
  name: (identifier) @local.definition.function)
  (#set! local.scope "parent"))

(namespace_import
  (identifier) @local.definition.namespace)

(for_in_statement
  [
    "const"
    "let"
    "var"
  ]
  .
  (identifier) @local.definition.variable)

(for_of_statement
  [
    "const"
    "let"
    "using"
    "var"
  ]
  .
  (identifier) @local.definition.variable)

(for_of_statement
  "index"
  .
  (identifier) @local.definition.variable)

(jsx_for_expression
  [
    "const"
    "let"
    "using"
    "var"
  ]
  .
  (identifier) @local.definition.variable)

(jsx_for_expression
  "index"
  .
  (identifier) @local.definition.variable)

(catch_clause
  parameter: (identifier) @local.definition.variable)

(jsx_catch_clause
  parameter: (identifier) @local.definition.variable)

([
  (array_pattern
    (identifier) @local.definition.variable)
  (assignment_pattern
    left: (identifier) @local.definition.variable)
  (object_assignment_pattern
    left: (_) @local.definition.variable)
  (object_pattern
    (shorthand_property_identifier_pattern) @local.definition.variable)
  (pair_pattern
    value: (identifier) @local.definition.variable)
  (rest_pattern
    (identifier) @local.definition.variable)
]
  (#not-match? @local.definition.variable "^[A-Z]"))

([
  (array_pattern
    (identifier) @local.definition.variable.parameter)
  (assignment_pattern
    left: (identifier) @local.definition.variable.parameter)
  (object_assignment_pattern
    left: (_) @local.definition.variable.parameter)
  (object_pattern
    (shorthand_property_identifier_pattern) @local.definition.variable.parameter)
  (pair_pattern
    value: (identifier) @local.definition.variable.parameter)
  (rest_pattern
    (identifier) @local.definition.variable.parameter)
]
  (#has-ancestor? @local.definition.variable.parameter "formal_parameters")
  (#not-has-ancestor? @local.definition.variable.parameter "jsx_statement_container" "statement_block"))

(arrow_function
  parameter: (identifier) @local.definition.variable.parameter)

(required_parameter
  pattern: (identifier) @local.definition.variable.parameter)

(rest_parameter
  (identifier) @local.definition.variable.parameter)

(type_parameter
  .
  (identifier) @local.definition.type.parameter)

(infer_type
  .
  "infer"
  .
  (type_identifier) @local.definition.type.parameter)

(mapped_type_clause
  name: (type_identifier) @local.definition.type.parameter)

; References. What is called is a function, whatever holds it.

[
  (identifier)
  (type_identifier)
] @local.reference

(object
  (shorthand_property_identifier) @local.reference)

[
  (call_expression
    function: (identifier) @_)
  (new_expression
    constructor: (identifier) @_)
  (member_expression
    property: (identifier) @_)
  (property_name
    (identifier) @_)
  (labeled_statement
    label: (identifier) @_)
  (break_statement
    (identifier) @_)
  (continue_statement
    (identifier) @_)
  (component_declaration
    name: (identifier) @_)
  (fragment_declaration
    name: (identifier) @_)
  (required_parameter
    name: (identifier) @_)
]

; The names of the tags

[
  (jsx_attribute
    name: (identifier) @_)
  (jsx_element_name
    (identifier) @_)
  (jsx_hyphenated_name
    (identifier) @_)
  (jsx_member_name
    (identifier) @_)
  (jsx_namespace_name
    (identifier) @_)
  (jsx_non_namespaced_element_name
    (identifier) @_)
]
