[
  (compound_statement)
  (assignment_statement)
  (global_value_decl)
  (global_variable_decl)
  (return_statement)
  (switch_body)
  (template_list)
  (variable_or_value_statement)
] @indent

(template_args_end) @outdent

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

(ERROR
  (less_than) @indent @extend)
