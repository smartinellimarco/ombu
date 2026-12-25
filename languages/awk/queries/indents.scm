; From Helix (MPL-2.0), and what it doesn't have.

[
  (assignment_exp)
  (block)
  (func_call)
  (grouping)
  (print_statement)
  (printf_statement)
  (return_statement)
  (switch_case)
  (switch_default)
] @indent

(func_call
  ")" @outdent)

(grouping
  ")" @outdent)

(block
  "}" @outdent)

; The cases of a switch are at its level
(switch_body
  "{" @opener)

[
  (switch_case)
  (switch_default)
] @extend

[
  (break_statement)
  (exit_statement)
  (next_statement)
  (nextfile_statement)
  (return_statement)
] @extend.prevent-once

; Bodies without braces
([
  (do_while_statement
    body: (_) @indent)
  (for_in_statement
    body: (_) @indent)
  (for_statement
    body: (_) @indent)
  (if_statement
    body: (_) @indent)
  (while_statement
    body: (_) @indent)
] @anchor
  (#not-kind-eq? @indent "block"))

(else_clause
  "else" @anchor
  body: (_) @indent
  (#not-kind-eq? @indent "block")
  (#not-kind-eq? @indent "if_statement"))

; What follows the first one on the line of the bracket goes below it
(exp_list) @align @anchor

((func_call
  "("
  .
  (args) @anchor) @align
  (#same-line? @align @anchor))

((func_def
  "(" @_open
  .
  (param_list) @align @anchor)
  (#same-line? @_open @anchor))

((func_def
  "(" @anchor
  .
  (param_list) @indent)
  (#not-same-line? @anchor @indent))

; A condition goes on below where it starts
[
  (grouping
    (binary_exp) @align @anchor)
  (if_statement
    condition: (binary_exp) @align @anchor)
  (while_statement
    condition: (binary_exp) @align @anchor)
]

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
    ":"
    "="
    "?"
    "do"
    "else"
  ] @indent @extend)

((ERROR
  [
    "print"
    "printf"
  ] @opener
  .
  (_) @anchor
  "," .) @align @extend
  (#same-line? @opener @anchor))

(ERROR
  "switch"
  "{" @opener)

((ERROR
  "(" @opener
  .
  (_) @anchor) @align @extend
  (#same-line? @opener @anchor))
