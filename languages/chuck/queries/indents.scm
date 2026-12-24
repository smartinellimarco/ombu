[
  (arguments)
  (array)
  (block)
  (class_body)
  (condition)
  (parameters)
  (parenthesized_expression)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

; A body with no braces goes under its header
([
  (for_each_statement
    body: (_) @indent)
  (for_statement
    body: (_) @indent)
  (if_statement
    consequence: (_) @indent)
  (repeat_statement
    body: (_) @indent)
  (until_statement
    body: (_) @indent)
  (while_statement
    body: (_) @indent)
] @anchor
  (#not-kind-eq? @indent "block" "empty_statement"))

(if_statement
  "else" @anchor
  alternative: (_) @indent
  (#not-kind-eq? @indent "block" "if_statement"))

; a => b
;   => c;
((expression_statement
  (_) @_first) @indent
  (#not-one-line? @_first))

(comment) @opaque
