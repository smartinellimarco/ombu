[
  (annotation_arguments)
  (argument_list)
  (array_expression)
  (array_type)
  (block)
  (constant_arguments)
  (constant_parameters)
  (field_initializer_list)
  (field_list)
  (final_type
    "<")
  (function_type)
  (index_expression)
  (interface_body)
  (parameter_list)
  (parenthesized_expression)
  (program_body)
  (repeat_expression)
  (tuple_expression)
  (tuple_pattern)
  (tuple_type)
] @rainbow.scope

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @rainbow.bracket

(constant_arguments
  [
    "<"
    ">"
  ] @rainbow.bracket)

(constant_parameters
  [
    "<"
    ">"
  ] @rainbow.bracket)

(final_type
  [
    "<"
    ">"
  ] @rainbow.bracket)
