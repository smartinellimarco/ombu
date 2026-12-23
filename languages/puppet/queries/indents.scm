[
  (access_expression
    "[" @anchor)
  (array)
  (block)
  (case_statement
    "{" @anchor)
  (function_call
    "(" @anchor)
  (hash)
  (include_statement)
  (parameter_list)
  (parenthesized_expression)
  (resource_body)
  (resource_collector
    "{" @anchor)
  (resource_declaration
    "{" @anchor)
  (resource_default
    "{" @anchor)
  (selector
    "{" @anchor)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

[
  (comment)
  (heredoc_body)
  (string)
] @opaque
