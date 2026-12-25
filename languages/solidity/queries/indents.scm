[
  (assembly_statement)
  (block_statement)
  (contract_body)
  (enum_body)
  (error_declaration)
  (event_definition)
  (function_body)
  (import_directive)
  (inline_array_expression)
  (parenthesized_expression)
  (struct_body)
  (struct_expression)
  (tuple_expression)
  (yul_block)
  (yul_function_call)
  (yul_switch_statement)
] @indent

(call_expression
  "(" @anchor) @indent

(emit_statement
  "(" @anchor) @indent

(revert_arguments) @indent

(call_argument
  "{") @indent

(function_definition
  "(" @anchor) @indent

(constructor_definition
  "(" @anchor) @indent

(modifier_definition
  "(" @anchor) @indent

(return_type_definition) @indent

((variable_declaration_statement
  "=" @_sign
  value: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

(return_statement) @indent

; a
;   .b()
;   .c()
([
  (array_access)
  (call_expression)
  (member_expression)
  (slice_access)
] @indent
  (#breaks-in? @indent "member_expression"))

[
  ")"
  "]"
  "}"
] @outdent

[
  (comment)
  (string)
] @opaque
