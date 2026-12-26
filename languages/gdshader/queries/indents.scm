; inherits: _semicolon
([
  (case_statement)
  (expression_statement)
  (return_statement)
  (variable_declaration)
] @indent
  (#not-match? @indent "^\\s*$"))

(comment) @opaque

(preproc) @margin

; What goes below a `case`, before it has anything
(case_statement
  ":" @indent @extend)

((init_declarator
  operator: "=" @_sign
  value: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

; A body without braces
([
  (do_statement
    "do" @anchor
    consequence: (_) @indent)
  (for_statement
    "for" @anchor
    consequence: (_) @indent)
  (if_statement
    "if" @anchor
    consequence: (_) @indent)
  (while_statement
    "while" @anchor
    consequence: (_) @indent)
]
  (#first-on-line? @indent)
  (#not-match? @indent "^\\s*$")
  (#not-kind-eq? @indent "compound_statement"))

((else_clause
  "else" @anchor
  (_) @indent)
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "compound_statement" "if_statement"))

; What comes after a case is still in it, until something leaves it
(case_statement) @extend

(case_statement
  [
    (break_statement)
    (continue_statement)
    (return_statement)
  ] .) @extend.prevent-once

; What is left open
([
  (else_clause
    "else" @indent @extend
    (expression_statement) @_nothing)
  (for_statement
    "for" @anchor
    ")" @indent @extend
    consequence: (expression_statement) @_nothing)
  (if_statement
    "if" @anchor
    (parenthical_expression
      ")" @indent @extend)
    consequence: (expression_statement) @_nothing)
  (while_statement
    "while" @anchor
    (parenthical_expression
      ")" @indent @extend)
    consequence: (expression_statement) @_nothing)
]
  (#match? @_nothing "^\\s*$"))

(ERROR
  [
    "if"
    "switch"
    "while"
  ] @opener
  .
  (parenthical_expression) @indent @extend)

(for_statement
  ")" @indent @extend .)

(ERROR
  "for" @opener
  "("
  ")" @indent @extend)

(ERROR
  [
    "="
    "?"
    "do"
    "else"
  ] @indent @extend)

(ERROR
  (_) @_before
  .
  [
    "&&"
    "*"
    "+"
    "-"
    "/"
    "||"
  ] @indent @extend)
