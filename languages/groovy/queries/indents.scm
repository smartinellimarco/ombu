[
  (arguments)
  (command_expression)
  (index_expression)
  (parameters)
  (switch_case)
] @indent

[
  (block_comment)
  (string)
] @opaque

; What goes below a `case`, before it has anything
(switch_case
  [
    "->"
    ":"
  ] @indent @extend)

((binary_expression) @indent
  (#not-has-ancestor? @indent "parenthesized_expression"))

((ternary_expression) @indent
  (#not-has-ancestor? @indent "parenthesized_expression"))

; A body without braces
([
  (do_statement
    "do" @anchor
    body: (_) @indent)
  (for_statement
    "for" @anchor
    body: (_) @indent)
  (if_statement
    "if" @anchor
    consequence: (_) @indent)
  (while_statement
    "while" @anchor
    body: (_) @indent)
]
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "block"))

((if_statement
  "else" @anchor
  alternative: (_) @indent)
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "block" "if_statement"))

; a
;   .b()
;   .c()
([
  (call_expression)
  (index_expression)
  (member_expression)
] @indent
  (#breaks-in? @indent "member_expression"))

; What goes below its sign
((variable
  "=" @_sign
  value: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((assignment_expression
  right: (_) @_value) @indent
  (#not-same-line? @indent @_value))

; What comes after a case is still in it, until something leaves it
(switch_case) @extend

(switch_case
  [
    (break_statement)
    (continue_statement)
    (return_statement)
    (throw_statement)
  ] .) @extend.prevent-once

; What is left open
([
  (for_statement
    body: (expression_statement) @_nothing)
  (if_statement
    consequence: (expression_statement) @_nothing
    !alternative)
  (while_statement
    body: (expression_statement) @_nothing)
] @indent @extend
  (#match? @_nothing "^\\s*$"))

((if_statement
  "else" @indent @extend
  alternative: (expression_statement) @_nothing)
  (#match? @_nothing "^\\s*$"))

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
    "("
    "->"
    ":"
    "="
    "["
    "do"
    "else"
    "{"
  ] @indent @extend)

(ERROR
  "for" @opener
  "("
  ")" @indent @extend)

; a ||
;     b ||
(ERROR
  (_) @anchor
  .
  [
    "&&"
    "*"
    "+"
    "-"
    "/"
    "||"
  ] @indent @extend)

; println a,
;     b
((ERROR
  (identifier) @_name
  .
  (_) @_first
  "," @indent @extend .)
  (#next-to? @_name @_first)
  (#same-line? @_name @_first)
  (#same-line? @_first @indent))

(_
  (expression_statement) @anchor
  .
  (ERROR
    .
    "," @indent @extend))

; class A implements
;     B,
;     C {}
(ERROR
  [
    "extends"
    "implements"
  ] @indent @extend .)

(ERROR
  [
    "extends"
    "implements"
  ] @opener
  "," .) @indent @extend

(class_declaration
  "class" @anchor
  [
    (extends_clause)
    (implements_clause)
  ] @indent)
