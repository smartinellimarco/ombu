[
  (argument_list)
  (array_expression)
  (block)
  (constant_arguments)
  (field_initializer_list)
  (field_list)
  (interface_body)
  (parameter_list)
  (parenthesized_expression)
  (program_body)
  (tuple_expression)
  (tuple_type)
] @indent

[
  (assignment_statement)
  (constant_declaration)
  (expression_statement)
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

(block_comment) @opaque
