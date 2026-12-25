[
  (arguments)
  (assignments)
  (list)
  (parameters)
  (parenthesized_expression)
  (union_block)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

(block_comment) @opaque

; What a transformation is applied to, below it
(transform_chain
  (transform_chain) @indent) @anchor

([
  (for_block
    body: (_) @indent)
  (if_block
    consequence: (_) @indent)
  (if_block
    "else"
    alternative: (_) @indent)
  (intersection_for_block
    body: (_) @indent)
  (let_block
    body: (_) @indent)
] @anchor
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "union_block"))

((function_item
  "=" @_sign
  .
  [
    (block_comment)
    (line_comment)
  ]*
  .
  (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((var_declaration
  (assignment
    "=" @_sign
    value: (_) @_value)) @indent
  (#not-same-line? @_sign @_value))

; What is left open
(ERROR
  [
    "for"
    "if"
  ] @opener
  .
  [
    (assignments)
    (parenthesized_expression)
  ] @indent @extend)

(ERROR
  [
    "="
    "else"
  ] @indent @extend)

(module_call) @indent @extend
