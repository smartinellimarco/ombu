[
  (array)
  (attribute_modifier)
  (collection)
  (list_expression)
  (parameters)
  (shape)
  (shape_type_specifier)
  (switch_case)
  (switch_default)
  (tuple)
  (tuple_type_specifier)
  (xhp_expression)
  (xhp_open_close)
] @indent

(trait_use_clause
  "{" @anchor) @indent

(use_statement
  "{" @anchor) @indent

; class A
;   extends B
;   implements C {
(_
  [
    (extends_clause)
    (implements_clause)
  ] @indent) @anchor

; implements
;   A,
;   B
[
  (extends_clause)
  (implements_clause)
] @indent.always

; attribute
;   int a,
;   string b;
(xhp_attribute_declaration) @indent

; const string A =
;   b;
((_
  "=" @anchor
  .
  (_) @indent)
  (#not-same-line? @anchor @indent)
  (#not-has-parent? @anchor "binary_expression"))

(where_clause) @indent

; 'a' =>
;   b
((element_initializer
  "=>" @anchor
  .
  (_) @indent)
  (#not-same-line? @anchor @indent))

; a
;   as b
((as_expression) @indent
  (#not-has-ancestor? @indent "parenthesized_expression"))

(xhp_close) @outdent

(xhp_open_close
  "/>" @outdent)

; A body without braces
([
  (do_statement
    "do" @anchor
    body: (_) @indent)
  (for_statement
    "for" @anchor
    body: (_) @indent)
  (foreach_statement
    "foreach" @anchor
    body: (_) @indent)
  (if_statement
    .
    "if" @anchor
    [
      body: (_)
      else: (_)
    ] @indent)
  (while_statement
    "while" @anchor
    body: (_) @indent)
]
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "comment" "compound_statement"))

[
  (comment)
  (heredoc)
  (string)
] @opaque

; What goes below a `case`, before it has anything
(switch_case
  ":" @indent @extend)

(switch_default
  ":" @indent @extend)

; f(
;   a .
;   b,
; )
((binary_expression
  operator: _ @_operator) @indent
  (#not-kind-eq? @_operator "&&" "*" "+" "-" "." "/" "||")
  (#not-has-parent? @indent "parenthesized_expression"))

((binary_expression
  operator: _ @_operator) @indent
  (#kind-eq? @_operator "&&" "*" "+" "-" "." "/" "||")
  (#not-has-parent? @indent
    "argument" "array" "binary_expression" "collection" "parenthesized_expression" "tuple"))

((argument
  (binary_expression) @indent)
  (#not-first-on-line? @indent))

; a
;   ? b
;   : c(
;       d,
;     )
((ternary_expression) @indent
  (#not-has-parent? @indent "ternary_expression"))

((ternary_expression
  [
    ":"
    "?"
  ] @_sign
  .
  (_) @indent.always)
  (#first-on-line? @_sign)
  (#same-line? @_sign @indent.always)
  (#not-kind-eq? @indent.always "ternary_expression"))

((return_statement
  (_) @_value) @indent
  (#not-kind-eq? @_value "anonymous_function_expression" "lambda_expression"))

((lambda_expression
  "==>" @_sign
  body: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

; a
;   ->b()
;   ->c()
([
  (call_expression)
  (selection_expression)
  (subscript_expression)
] @indent
  (#breaks-in? @indent "selection_expression"))

; What comes after a case is still in it, until something leaves it
[
  (switch_case)
  (switch_default)
] @extend

(switch_case
  [
    (break_statement)
    (continue_statement)
    (return_statement)
    (throw_statement)
  ] .) @extend.prevent-once

(switch_default
  [
    (break_statement)
    (continue_statement)
    (return_statement)
    (throw_statement)
  ] .) @extend.prevent-once

; What is left open
(ERROR
  [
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
    "==>"
    "=>"
    "?"
    "attribute"
    "do"
    "else"
    "extends"
    "implements"
    "return"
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
  _ @anchor
  .
  [
    "&&"
    "."
    "||"
  ] @indent @extend) @_error
  (#same-line? @_error @anchor))

(ERROR
  (xhp_open) @opener) @indent @extend

(ERROR
  "<" @opener
  .
  (xhp_identifier)) @indent @extend
