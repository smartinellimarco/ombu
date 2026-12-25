; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (arguments)
  (asm_expression)
  (block)
  (enum_declaration)
  (error_set_declaration)
  (initializer_list)
  (opaque_declaration)
  (parameters)
  (parenthesized_expression)
  (struct_declaration)
  (switch_expression)
  (union_declaration)
] @indent

; a
;   .b()
;   .c()
([
  (call_expression)
  (field_expression)
  (index_expression)
] @indent
  (#breaks-in? @indent "field_expression"))

[
  ")"
  "]"
  "}"
] @outdent

((binary_expression) @indent
  (#not-has-ancestor? @indent "parenthesized_expression"))

((assignment_expression
  "=" @_sign
  right: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((variable_declaration
  "=" @_sign
  .
  (comment)*
  .
  (_) @_value) @indent
  (#not-same-line? @_sign @_value))

; if (a)⏎ b
(if_statement
  body: (_) @indent
  (#not-kind-eq? @indent "block" "block_expression")) @anchor

(for_statement
  body: (_) @indent
  (#not-kind-eq? @indent "block" "block_expression")) @anchor

(while_statement
  body: (_) @indent
  (#not-kind-eq? @indent "block" "block_expression")) @anchor

; What is left open
(ERROR
  [
    "for"
    "if"
    "switch"
    "while"
  ] @opener
  .
  (_) @indent @extend)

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
    "=>"
    "else"
  ] @indent @extend)
