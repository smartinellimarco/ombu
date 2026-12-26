[
  (argument_list)
  (asm_arrangement)
  (asm_block)
  (asm_function_body)
  (asm_sequence)
  (block_statement)
  (bounced_function)
  (bounced_type)
  (catch_clause)
  (contract_attributes)
  (contract_body)
  (destruct_bind_list)
  (do_until_statement)
  (external_function)
  (foreach_statement)
  (function_body)
  (generic_parameter_list)
  (get_attribute "(")
  (if_statement)
  (instance_argument_list)
  (map_body)
  (map_type)
  (message_body)
  (message_value)
  (native_function)
  (parameter_list)
  (parenthesized_expression)
  (receive_function)
  (repeat_statement)
  (set_body)
  (set_type)
  (struct_body)
  (trait_attributes)
  (trait_body)
  (while_statement)
] @rainbow.scope

[
  "("
  ")"
  "<{"
  "{"
  "}"
  "}>"
  "}>CONT"
  "}>c"
  "}>s"
] @rainbow.bracket

[
  (bounced_type
    [
      "<"
      ">"
    ] @rainbow.bracket)
  (generic_parameter_list
    [
      "<"
      ">"
    ] @rainbow.bracket)
  (map_type
    [
      "<"
      ">"
    ] @rainbow.bracket)
  (set_type
    [
      "<"
      ">"
    ] @rainbow.bracket)
]
