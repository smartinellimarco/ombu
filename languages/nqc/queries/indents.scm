; inherits: c

([
  (repeat_statement
    body: (_) @_body)
  (until_statement
    body: (_) @_body)
] @indent
  (#not-kind-eq? @_body "compound_statement"))
