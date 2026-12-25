; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; What goes on of an expression goes two levels in, and what a list has, one
[
  (arguments)
  (parameters)
  (parenthesized_expression)
  (subscript_arguments)
] @indent.twice

[
  (class_definition)
  (constructor_definition)
  (for_statement)
  (function_definition)
  (get_body)
  (if_statement)
  (lambda)
  (match_statement)
  (pattern_section)
  (set_body)
  (setget)
  (while_statement)
] @indent

[
  (class_definition)
  (constructor_definition)
  (for_statement)
  (function_definition)
  (get_body)
  (if_statement)
  (lambda)
  (match_statement)
  (pattern_section)
  (set_body)
  (setget)
  (while_statement)
] @extend

; What is on the line of its head ends there
((_
  ":" @_sign
  (body
    .
    (_) @_first) @extend.prevent-once)
  (#same-line? @_sign @_first))

[
  (break_statement)
  (continue_statement)
  (pass_statement)
  (return_statement)
] @extend.prevent-once

[
  (elif_clause)
  (else_clause)
] @outdent

; if (
;		a
; ):
[
  (parameters
    ")" @outdent.twice)
  (parenthesized_expression
    ")" @outdent.twice)
]

; (
;		a
;				.b()
; )
((attribute) @indent.twice
  (#breaks-in? @indent.twice)
  (#has-ancestor? @indent.twice "arguments" "array" "dictionary" "parenthesized_expression"))

; a = b and \
;		c
(line_continuation) @join

_ @join.twice

; What is left open
(ERROR
  [
    "class"
    "elif"
    "else"
    "for"
    "func"
    "if"
    "match"
    "var"
    "while"
  ] @opener) @indent @extend

(ERROR
  "(" @opener) @indent.twice

(string) @opaque
