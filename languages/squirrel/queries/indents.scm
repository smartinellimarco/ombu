; inherits: _semicolon
; From nvim-treesitter (Apache-2.0).

[
  (call_expression)
  (case_statement)
  (class_declaration)
  (class_expression)
  (default_statement)
  (enum_declaration)
  (return)
  (switch_statement)
  (table)
] @indent

(call_expression
  ")" @outdent)

(parenthesized_expression
  ")" @outdent)

; The parameters go up to the `)`, that has no level of its own
(function_declaration
  "(" @anchor
  .
  (comment)*
  .
  (parameters) @indent @extend)

(anonymous_function
  "(" @anchor
  .
  (comment)*
  .
  (parameters) @indent @extend)

[
  (comment)
  (verbatim_string)
] @opaque

; Where the brace has a line of its own
(class_declaration
  "{" @outdent)

(class_expression
  "{" @outdent)

(enum_declaration
  "{" @outdent)

(switch_statement
  "{" @outdent)

; What goes below a `case`, before it has anything
(case_statement
  ":" @indent @extend)

(default_statement
  ":" @indent @extend)

; A body without braces
([
  (do_while_statement
    "do" @anchor
    .
    (_) @indent)
  (for_statement
    "for" @anchor
    ")"
    .
    (_) @indent)
  (foreach_statement
    "foreach" @anchor
    ")"
    .
    (_) @indent)
  (if_statement
    "if" @anchor
    consequence: (_) @indent)
  (while_statement
    "while" @anchor
    ")"
    .
    (_) @indent)
]
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "block" "comment"))

((else_statement
  "else" @anchor
  alternative: (_) @indent)
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "block" "comment" "if_statement"))

; What comes after a case is still in it, until something leaves it
[
  (case_statement)
  (default_statement)
] @extend

(case_statement
  [
    (break)
    (continue)
    (return)
    (throw_statement)
  ] .) @extend.prevent-once

(default_statement
  [
    (break)
    (continue)
    (return)
    (throw_statement)
  ] .) @extend.prevent-once

; What is left open
([
  (else_statement
    alternative: (identifier) @_nothing)
  (if_statement
    consequence: (identifier) @_nothing)
] @indent @extend
  (#match? @_nothing "^\\s*$"))

([
  (for_statement
    "for" @anchor
    ")" @indent @extend
    .
    (identifier) @_nothing)
  (foreach_statement
    "foreach" @anchor
    ")" @indent @extend
    .
    (identifier) @_nothing)
]
  (#match? @_nothing "^\\s*$"))

(ERROR
  [
    "if"
    "while"
  ] @opener
  .
  (parenthesized_expression) @indent @extend)

(ERROR
  [
    "for"
    "foreach"
    "switch"
  ] @opener
  "("
  ")" @indent @extend)

(while_statement
  "while" @anchor
  ")" @indent @extend .)

(ERROR
  [
    ":"
    "="
    "?"
    "do"
    "else"
  ] @indent @extend)

(ERROR
  "extends" @indent @extend .)
