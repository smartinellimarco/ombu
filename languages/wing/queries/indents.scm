[
  (argument_list)
  (array_literal)
  (block)
  (class_implementation)
  (enum_definition)
  (interface_implementation)
  (json_map_literal)
  (lift_qualifications)
  (map_literal)
  (parameter_list)
  (parenthesized_expression)
  (struct_definition)
  (struct_literal)
] @indent

; a
;   .b()
;   .c()
([
  (call)
  (reference)
  (structured_access_expression)
] @indent
  (#breaks-in? @indent "nested_identifier"))

[
  ")"
  "]"
  "}"
] @outdent

[
  (comment)
  (non_interpolated_string)
  (string)
] @opaque
