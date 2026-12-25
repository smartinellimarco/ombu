[
  (array_expression)
  (block_statement)
  (call_expression)
  (function_body)
  (parameter_list)
  (template_body)
  (tuple_expression)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

; A body without braces
([
  (for_statement
    "for" @anchor
    ")"
    .
    (_) @indent)
  (if_statement
    "if" @anchor
    ")"
    .
    (_) @indent)
  (while_statement
    "while" @anchor
    ")"
    .
    (_) @indent)
]
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "block_statement"))

((if_statement
  "else" @anchor
  .
  (_) @indent)
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "block_statement" "if_statement"))

(comment) @opaque

; What is left open
(ERROR
  [
    "for"
    "if"
    "while"
  ] @opener
  "("
  ")" @indent @extend)

(ERROR
  [
    "="
    "else"
  ] @indent @extend)
