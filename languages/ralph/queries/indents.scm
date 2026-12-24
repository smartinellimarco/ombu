[
  (annotation_arguments)
  (approved_assets)
  (argument_list)
  (array_expression)
  (block)
  (contract_body)
  (enum_body)
  (field_initializer_list)
  (field_list)
  (interface_body)
  (parameter_list)
  (parenthesized_expression)
  (script_body)
  (struct_pattern)
  (tuple_expression)
  (tuple_type)
] @indent

[
  (assignment_statement)
  (constant_declaration)
  (let_statement)
  (return_statement)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

; What is left open
(ERROR
  [
    "->"
    "="
  ] @indent @extend)
