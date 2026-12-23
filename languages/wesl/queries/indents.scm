[
  (compound_statement)
  (import_collection)
  (paren_expression)
  (assignment_statement)
  (global_value_decl)
  (global_variable_decl)
  (return_statement)
  (struct_body)
  (switch_body)
  (variable_or_value_statement)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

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
