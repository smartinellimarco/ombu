[
  (array_literal)
  (block)
  (enum_definition)
  (map_literal)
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
  (comment)
  (non_interpolated_string)
  (string)
] @opaque
