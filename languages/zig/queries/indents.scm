; inherits: _semicolon
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (asm_expression)
  (enum_declaration)
  (error_set_declaration)
  (opaque_declaration)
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

; a = if (b)⏎ c⏎else⏎ d
((_
  "if" @anchor
  ")"
  .
  (payload)?
  .
  (_) @indent)
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "block" "block_expression" "payload"))

((_
  "else" @anchor
  .
  (payload)?
  .
  (_) @indent)
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "block" "block_expression" "payload"))

; a catch |b|⏎ c
((catch_expression
  "catch" @anchor
  .
  (payload)?
  .
  (_) @indent)
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "block" "block_expression" "payload"))

; What follows a string of many lines goes where what holds it is
(arguments
  (multiline_string)
  .
  "," @outdent)

; : [a] "b" (c),
;   [d] "e" (f),
(asm_output
  ":"
  .
  (asm_output_item) @anchor
  (asm_output_item) @align)

(asm_input
  ":"
  .
  (asm_input_item) @anchor
  (asm_input_item) @align)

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
    "catch"
    "else"
    "for"
    "if"
    "while"
  ] @opener
  (payload) @indent @extend)

((if_expression
  "if" @anchor
  ")"
  (identifier) @indent @extend
  .)
  (#eq? @indent ""))

(ERROR
  [
    "="
    "=>"
    "catch"
    "else"
  ] @indent @extend)

(ERROR
  (multiline_string) @_before
  .
  "," @outdent)

(ERROR
  (asm_output
    ":"
    .
    (asm_output_item) @anchor
    "," @align @extend
    .))

(asm_expression
  (asm_output
    ":"
    .
    (asm_output_item) @anchor
    "," @align @extend
    .)
  (MISSING ")"))

(ERROR
  (asm_output
    (asm_input
      ":"
      .
      (asm_input_item) @anchor
      "," @align @extend
      .)))

(asm_expression
  (asm_output
    (asm_input
      ":"
      .
      (asm_input_item) @anchor
      "," @align @extend
      .))
  (MISSING ")"))
