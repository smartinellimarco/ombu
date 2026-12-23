; inherits: _soql,_sosl

[
  (accessor_list)
  (annotation_argument_list)
  (argument_list)
  (array_access)
  (array_initializer)
  (block)
  (cast_expression)
  (catch_clause)
  (class_body)
  (constructor_body)
  (dimensions)
  (dimensions_expr)
  (element_value_array_initializer)
  (enhanced_for_statement)
  (enum_body)
  (for_statement)
  (formal_parameters)
  (interface_body)
  (map_initializer)
  (parenthesized_expression)
  (query_expression)
  (switch_block)
  (trigger_declaration)
  (type_arguments)
  (type_parameters)
] @rainbow.scope

[
  "["
  "]"
  "{"
  "}"
] @rainbow.bracket

(type_arguments
  [
    "<"
    ">"
  ] @rainbow.bracket)

(type_parameters
  [
    "<"
    ">"
  ] @rainbow.bracket)
