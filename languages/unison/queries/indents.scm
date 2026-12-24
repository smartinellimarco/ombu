; From Helix (MPL-2.0).

[
  (ability_declaration)
  (delay_block)
  (exp_let)
  (literal_list)
  (match_expression)
  (match_expression_lambda)
  (pattern_case)
  (record)
  (term_definition)
  (tuple_or_parenthesized)
  (type_declaration)
  (type_signature)
] @indent

(handler
  "handle" @anchor
  .
  (comment)*
  .
  (block) @indent)

(handler
  "with" @anchor
  .
  (comment)*
  .
  (block) @indent)

(exp_if
  "then" @anchor
  consequence: (block) @indent)

(exp_if
  "else" @anchor
  alternative: (block) @indent)

(else_if
  "then" @anchor
  consequence: (block) @indent)

[
  "]"
  "}"
  ")"
] @outdent

; What is left open
; What ends by its column goes on in the lines below
((_
  [
    "->"
    "="
    "do"
    "else"
    "handle"
    "then"
    "with"
  ] @anchor
  .
  (block) @extend)
  (#not-same-line? @anchor @extend))

[
  (ability_declaration)
  (match_expression)
  (match_expression_lambda)
] @extend

(term_definition
  "=" @extend .)

(delay_block
  "do" @extend .)

(ERROR
  [
    "cases"
    "handle"
    "if"
    "let"
    "match"
  ] @opener) @indent @extend

(ERROR
  [
    "->"
    ":"
    "="
    "do"
    "else"
    "then"
    "where"
    "with"
  ] @indent @extend)

(ERROR
  [
    "("
    "["
    "{"
  ] @opener
  .
  (_) @anchor
  (#same-line? @opener @anchor)) @align @extend

[
  (doc_block)
  (literal_text)
] @opaque
