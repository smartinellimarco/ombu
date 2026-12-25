(constant_arguments) @indent

[
  (assignment_statement)
  (constant_declaration)
  (expression_statement)
  (let_statement)
  (return_statement)
] @indent

; What is left open
(ERROR
  [
    "->"
    "="
  ] @indent @extend)

(block_comment) @opaque
