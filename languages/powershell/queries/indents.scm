[
  (argument_list)
  (array_expression)
  (attribute)
  (block)
  (class_body)
  (command)
  (enum_body)
  (hash_literal)
  (index_expression)
  (invocation_expression)
  (member_expression)
  (parameters)
  (parenthesized_expression)
  (pipeline)
  (sub_expression)
  (switch_body)
  (ternary_expression)
] @indent

(assignment
  right: (binary_expression) @indent)

(hash_entry
  value: (binary_expression) @indent)

[
  ")"
  "]"
  "}"
] @outdent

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
