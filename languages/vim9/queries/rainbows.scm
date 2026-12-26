; inherits: _vim

[
  (block)
  (cast_expression)
  (computed_key)
  (enum_value)
  (function_type)
  (generic_type)
  (type_arguments)
  (type_parameters)
  (variable_list)
] @rainbow.scope

(cast_expression
  [
    "<"
    ">"
  ] @rainbow.bracket)

(generic_type
  [
    "<"
    ">"
  ] @rainbow.bracket)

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
