; From Helix (MPL-2.0).

[
  (address_block)
  (binary_expression)
  (dot_expression)
  (let_statement)
  (match_arm)
  (match_expression)
  (use_module_members)
  (vector_literal)
] @indent

(block_comment) @opaque

; What is left open
(ERROR
  [
    "&"
    "*"
    "+"
    "-"
    "<"
    "="
    "=>"
    ">"
    "|"
    "||"
    (binary_operator)
  ] @indent @extend .)
