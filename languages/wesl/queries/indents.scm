[
  (compound_statement)
  (assignment_statement)
  (global_value_decl)
  (global_variable_decl)
  (return_statement)
  (switch_body)
  (variable_or_value_statement)
] @indent

(block_comment) @opaque

[
  (attribute
    "(" @anchor)
  (call_expression
    "(" @anchor)
  (func_call_statement
    "(" @anchor)
  (function_header
    "(" @anchor)
] @indent

(preproc_directive) @margin
