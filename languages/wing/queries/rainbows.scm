[
  (argument_list)
  (array_literal)
  (block "{")
  (class_field "(")
  (class_implementation)
  (closure "(")
  (enum_definition)
  (function_type "(")
  (immutable_container_type)
  (interface_implementation)
  (intrinsic "(")
  (json_map_literal)
  (lift_qualification "[")
  (lift_qualifications)
  (map_literal)
  (method_definition "(")
  (mutable_container_type)
  (optional "(")
  (parameter_definition "(")
  (parameter_list)
  (parameter_type_list)
  (parenthesized_expression)
  (parenthesized_identifier)
  (struct_definition)
  (struct_field "(")
  (struct_literal)
  (structured_access_expression)
  (template_substitution)
  (variable_definition_statement "(")
] @rainbow.scope

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @rainbow.bracket

[
  (immutable_container_type
    [
      "<"
      ">"
    ] @rainbow.bracket)
  (mutable_container_type
    [
      "<"
      ">"
    ] @rainbow.bracket)
]
