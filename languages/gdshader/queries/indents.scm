[
  (argument_list)
  (case_statement)
  (compound_statement)
  (initializer_list)
  (parameter_list)
  (parenthical_expression)
  (return_statement)
  (struct_fields)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

(comment) @opaque

(preproc) @margin

; What goes below a `case`, before it has anything
(case_statement
  ":" @indent @extend)

((init_declarator
  operator: "=" @_sign
  value: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((if_statement
  consequence: (_) @_body) @indent
  (#not-kind-eq? @_body "compound_statement"))

(if_statement
  alternative: (else_clause) @outdent)

((for_statement
  consequence: (_) @_body) @indent
  (#not-kind-eq? @_body "compound_statement"))

((while_statement
  consequence: (_) @_body) @indent
  (#not-kind-eq? @_body "compound_statement"))

; What comes after a case is still in it, until something leaves it
(case_statement) @extend

(case_statement
  [
    (break_statement)
    (continue_statement)
    (return_statement)
  ] .) @extend.prevent-once

; What is left open
(ERROR
  [
    "if"
    "switch"
    "while"
  ] @opener
  .
  (parenthical_expression) @indent @extend)

(ERROR
  "for" @opener
  "("
  ")" @indent @extend)

(ERROR
  [
    "="
    "?"
    "else"
  ] @indent @extend)

(ERROR
  (_)
  .
  [
    "&&"
    "*"
    "+"
    "-"
    "/"
    "||"
  ] @indent @extend)
