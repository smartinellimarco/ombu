[
  (accept_statement)
  (actual_parameter_part)
  (block_statement)
  (case_statement)
  (enumeration_type_definition)
  (extended_return_statement)
  (formal_part)
  (generic_formal_part)
  (if_statement)
  (loop_statement)
  (named_array_aggregate)
  (package_body)
  (package_declaration)
  (positional_array_aggregate)
  (protected_body)
  (protected_type_declaration)
  (record_aggregate)
  (record_definition)
  (selective_accept)
  (subprogram_body)
  (task_body)
  (task_type_declaration)
] @indent

[
  ")"
  "begin"
  "else"
  "elsif"
  "end"
  "exception"
  "is"
  "loop"
  "or"
  "private"
  "then"
] @outdent

; What a `when` opens goes on until the next one
[
  (case_statement_alternative)
  (exception_handler)
  (variant)
] @indent @extend

((assignment_statement
  ":=" @_sign
  .
  (comment)*
  .
  (_) @_value) @indent
  (#not-same-line? @_sign @_value))

; What is left open
(ERROR
  [
    "case"
    "declare"
    "if"
    "loop"
    "package"
    "record"
    "select"
    "task"
    (function_specification)
    (procedure_specification)
  ] @opener) @indent @extend

(ERROR
  [
    ":="
    "=>"
  ] @indent @extend)
