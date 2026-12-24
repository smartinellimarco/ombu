[
  (action)
  (arguments)
  (assignment_statement)
  (block)
  (block_expression)
  (config_block)
  (declaration_statement)
  (indexes_list)
  (macro_parameters)
  (parenthesized_expression)
  (record_expression)
  (return_statement)
  (tuple_expression)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

; What is left open
(ERROR
  "=" @indent @extend)

[
  (block_comment)
  (string_literal)
] @opaque
