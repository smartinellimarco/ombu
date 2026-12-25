[
  (command)
  (index_expression)
  (invocation_expression)
  (member_expression)
  (pipeline)
  (ternary_expression)
] @indent

(assignment
  right: (binary_expression) @indent)

(hash_entry
  value: (binary_expression) @indent)

; What is left open
; What a line that ends in one goes on with
(ERROR
  [
    "|"
    "="
    (operator)
  ] @indent @extend)

((ERROR) @indent @extend
  (#match? @extend "`\\s*$"))

[
  (comment)
  (here_string)
  (string)
  (verbatim_here_string)
  (verbatim_string)
] @opaque
