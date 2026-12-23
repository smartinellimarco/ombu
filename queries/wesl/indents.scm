[
  (compound_statement)
  (import_collection)
  (paren_expression)
  (struct_body)
  (switch_body)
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

((variable_or_value_statement
  "=" @_sign
  .
  (_) @_value) @indent
  (#not-same-line? @_sign @_value))
