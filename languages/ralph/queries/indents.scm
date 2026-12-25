(struct_pattern) @indent

[
  (assignment_statement)
  (constant_declaration)
  (let_statement)
  (return_statement)
] @indent

; What is left open
(ERROR
  [
    "->"
    "="
  ] @indent @extend)
