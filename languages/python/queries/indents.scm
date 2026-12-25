; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (list)
  (tuple)
  (dictionary)
  (set)
  (import_from_statement)
  (parenthesized_expression)
  (generator_expression)
  (class_pattern)
  (union_pattern)
  (with_clause)
  (argument_list)
  (parameters)
] @indent

(subscript
  "[" @anchor) @indent

; A body goes a level from where what it is of starts, and what is below it can be of it
([
  (case_clause
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (class_definition
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (elif_clause
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (else_clause
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (except_clause
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (finally_clause
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (for_statement
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (function_definition
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (if_statement
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (match_statement
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (try_statement
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (while_statement
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (with_statement
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
] @anchor @extend)

; The comments before a body are out of it
([
  (case_clause
    ":"
    .
    (comment)+ @indent)
  (class_definition
    ":"
    .
    (comment)+ @indent)
  (elif_clause
    ":"
    .
    (comment)+ @indent)
  (else_clause
    ":"
    .
    (comment)+ @indent)
  (except_clause
    ":"
    .
    (comment)+ @indent)
  (finally_clause
    ":"
    .
    (comment)+ @indent)
  (for_statement
    ":"
    .
    (comment)+ @indent)
  (function_definition
    ":"
    .
    (comment)+ @indent)
  (if_statement
    ":"
    .
    (comment)+ @indent)
  (match_statement
    ":"
    .
    (comment)+ @indent)
  (try_statement
    ":"
    .
    (comment)+ @indent)
  (while_statement
    ":"
    .
    (comment)+ @indent)
  (with_statement
    ":"
    .
    (comment)+ @indent)
] @anchor)

; They go where the body does until they are written
(if_statement
  "if" @anchor
  [
    (elif_clause
      "elif" @indent @outdent)
    (else_clause
      "else" @indent @outdent)
  ])

(for_statement
  "for" @anchor
  (else_clause
    "else" @indent @outdent))

(try_statement
  "try" @anchor
  [
    (else_clause
      "else" @indent @outdent)
    (except_clause
      "except" @indent @outdent)
    (finally_clause
      "finally" @indent @outdent)
  ])

(while_statement
  "while" @anchor
  (else_clause
    "else" @indent @outdent))

[
  (return_statement)
  (break_statement)
  (continue_statement)
  (raise_statement)
  (pass_statement)
] @extend.prevent-once

; What is on the line of its head ends there
((_
  ":" @_sign
  (block) @extend.prevent-once)
  (#same-line? @_sign @extend.prevent-once)
  (#not-eq? @extend.prevent-once ""))

[
  ")"
  "]"
  "}"
] @outdent

; What follows the first one on the line of the bracket goes below it
([
  (argument_list
    .
    (_) @anchor)
  (dictionary
    .
    (_) @anchor)
  (list
    .
    (_) @anchor)
  (parameters
    .
    (_) @anchor)
  (parenthesized_expression
    .
    (_) @anchor)
  (set
    .
    (_) @anchor)
  (tuple
    .
    (_) @anchor)
] @align
  (#same-line? @align @anchor))

; Inside of a bracket, the bracket says
((line_continuation) @join
  (#not-has-ancestor? @join
    "argument_list" "c_parameters" "dictionary" "dictionary_comprehension" "generator_expression" "list"
    "list_comprehension" "parameters" "parenthesized_expression" "set" "set_comprehension" "subscript" "tuple"))

; The lines joined to a head go two levels in, as its body goes one
([
  "async"
  "case"
  "class"
  "def"
  "elif"
  "for"
  "if"
  "while"
  "with"
] @join.twice
  (#first-on-line? @join.twice))

(lambda) @indent

; What is left open
(ERROR
  "try" @_before
  .
  ":" @indent @extend)

(ERROR
  .
  "def") @indent @extend

(ERROR
  (block) @indent @extend)

(ERROR
  [
    "("
    "["
    "{"
  ] @opener
  .
  (_) @anchor
  (#same-line? @opener @anchor)) @align @extend

; String bodies (triple-quoted strings span lines) are literal content.
(string) @opaque
