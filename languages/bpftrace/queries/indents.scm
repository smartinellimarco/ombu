; inherits: _semicolon
[
  (assignment_statement)
  (config_block)
  (declaration_statement)
  (return_statement)
] @indent

; What is left open
(ERROR
  "=" @indent @extend)

[
  (block_comment)
  (string_literal)
] @opaque
