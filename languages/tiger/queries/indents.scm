; From nvim-treesitter (Apache-2.0).

[
  (array_expression)
  (array_value)
  (assignment_expression)
  (class_declaration)
  (class_type)
  (for_expression)
  (function_call)
  (function_declaration)
  (let_expression)
  (method_call)
  (method_declaration)
  (parameters)
  (record_expression)
  (record_type)
  (sequence_expression)
  (type_declaration)
  (variable_declaration)
  (while_expression)
] @indent

[
  ")"
  "]"
  "end"
  "in"
  "}"
] @outdent

(if_expression
  consequence: (_) @indent) @anchor

; What follows an `else if` is below the first `if`
((if_expression
  "else" @anchor
  alternative: (_) @indent)
  (#not-kind-eq? @indent "if_expression"))

; `then` can start a line, and then so does `else`
((if_expression
  "then" @indent) @anchor
  (#not-same-line? @indent @anchor))

((if_expression
  "then" @_then
  "else" @indent) @anchor
  (#not-same-line? @_then @anchor))

; What is left open
(ERROR
  [
    "class"
    "if"
    "let"
  ] @opener) @indent @extend

(ERROR
  [
    "="
    "do"
  ] @indent @extend)

(ERROR
  (operator) @indent @extend)

(if_expression
  [
    "else"
    "then"
  ] @indent @extend
  .
  (identifier) @_next
  (#match? @_next "^\\s*$"))

(ERROR
  "else" @indent @extend)

[
  (comment)
  (string_literal)
] @opaque
