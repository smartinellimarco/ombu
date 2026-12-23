[
  (annotation_arguments)
  (argument_list)
  (asm_body_rearrange)
  (assert_statement)
  (block_statement)
  (catch_clause "(")
  (contract_body)
  (do_while_statement)
  (enum_body)
  (if_statement)
  (instantiationT_list)
  (match_body)
  (match_expression)
  (object_literal_body)
  (parameter_list)
  (parenthesized_expression)
  (parenthesized_type)
  (repeat_statement)
  (struct_body)
  (struct_declaration "(")
  (tensor_expression)
  (tensor_type)
  (tensor_vars_declaration)
  (tuple_type)
  (tuple_vars_declaration)
  (type_parameters)
  (typed_tuple)
  (while_statement)
] @rainbow.scope

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @rainbow.bracket

(type_parameters ["<" ">"] @rainbow.bracket)
(instantiationT_list ["<" ">"] @rainbow.bracket)
