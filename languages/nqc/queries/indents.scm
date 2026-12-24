; inherits: c

([
  (repeat_statement
    body: (_) @_body)
  (until_statement
    body: (_) @_body)
] @indent
  (#not-kind-eq? @_body "compound_statement"))

; What is left open
(ERROR
  [
    "repeat"
    "until"
  ] @opener
  .
  (parenthesized_expression) @indent @extend)
