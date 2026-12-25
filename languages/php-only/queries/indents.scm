; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (anonymous_function_use_clause)
  (array_creation_expression)
  (case_statement)
  (colon_block)
  (conditional_expression)
  (default_statement)
  (list_literal)
  (switch_block)
  (use_declaration)
] @indent

; class A
;     extends B
;     implements C
; {
(_
  [
    (base_clause)
    (class_interface_clause)
  ] @indent) @anchor

; a
;     ->b()
;     ->c()
([
  (function_call_expression)
  (member_access_expression)
  (member_call_expression)
  (nullsafe_member_access_expression)
  (nullsafe_member_call_expression)
  (subscript_expression)
] @indent
  (#breaks-in? @indent "member_access_expression" "member_call_expression" "nullsafe_member_access_expression" "nullsafe_member_call_expression"))

; A body without braces
([
  (do_statement
    "do" @anchor
    body: (_) @indent)
  (else_clause
    "else" @anchor
    body: (_) @indent)
  (else_if_clause
    "elseif" @anchor
    body: (_) @indent)
  (for_statement
    "for" @anchor
    body: (_) @indent)
  (foreach_statement
    "foreach" @anchor
    body: (_) @indent)
  (if_statement
    "if" @anchor
    body: (_) @indent)
  (while_statement
    "while" @anchor
    body: (_) @indent)
]
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "colon_block" "comment" "compound_statement"))

[
  (comment)
  (heredoc)
  (nowdoc)
] @opaque

; What goes below a `case`, before it has anything
(case_statement
  ":" @indent @extend)

(default_statement
  ":" @indent @extend)

((binary_expression
  operator: _ @_operator) @indent
  (#not-kind-eq? @_operator ".")
  (#not-has-ancestor? @indent "parenthesized_expression"))

; f(
;     'a'
;     .'b'
; )
((binary_expression
  operator: ".") @indent
  (#not-has-parent? @indent "argument" "binary_expression")
  (#not-has-ancestor? @indent "parenthesized_expression"))

((argument
  (binary_expression
    operator: ".") @indent)
  (#not-first-on-line? @indent))

((return_statement
  (_) @_value) @indent
  (#not-kind-eq? @_value
    "anonymous_function" "arrow_function" "match_expression" "object_creation_expression"))

((assignment_expression
  "=" @_sign
  right: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

; What comes after a case is still in it, until something leaves it
[
  (case_statement)
  (default_statement)
] @extend

(case_statement
  [
    (break_statement)
    (continue_statement)
    (exit_statement)
    (goto_statement)
    (return_statement)
  ] .) @extend.prevent-once

(default_statement
  [
    (break_statement)
    (continue_statement)
    (exit_statement)
    (goto_statement)
    (return_statement)
  ] .) @extend.prevent-once

; What is left open. The parser makes up the `;` of a body that isn't there
([
  (else_if_clause
    "elseif" @anchor
    condition: (_
      ")" @indent @extend)
    body: (empty_statement) @_nothing)
  (for_statement
    "for" @anchor
    ")" @indent @extend
    .
    ";" @_nothing)
  (foreach_statement
    "foreach" @anchor
    ")" @indent @extend
    .
    ";" @_nothing)
  (if_statement
    "if" @anchor
    condition: (_
      ")" @indent @extend)
    body: (empty_statement) @_nothing)
  (while_statement
    "while" @anchor
    condition: (_
      ")" @indent @extend)
    body: (empty_statement) @_nothing)
]
  (#eq? @_nothing ""))

(ERROR
  [
    "elseif"
    "foreach"
    "if"
    "switch"
    "while"
  ] @opener
  .
  (parenthesized_expression) @indent @extend)

(ERROR
  [
    "for"
    "foreach"
  ] @opener
  "("
  ")" @indent @extend)

(ERROR
  [
    ":"
    "="
    "=>"
    "?"
    "do"
    "else"
    "extends"
    "implements"
  ] @indent @extend)

; An operand that starts its line has the next one under it
((ERROR
  _ @_before
  .
  (_) @anchor
  .
  [
    "&&"
    "."
    "||"
  ] @indent @extend)
  (#same-line? @_before @anchor))

((ERROR
  .
  (_) @_first
  .
  [
    "&&"
    "."
    "||"
  ] @indent @extend) @_error
  (#same-line? @_error @_first))

(ERROR
  [
    (case_statement)
    (default_statement)
    (else_clause)
    (else_if_clause)
  ] @indent @extend)

(ERROR
  "use" @opener
  .
  (_)
  ","
  .) @indent @extend
