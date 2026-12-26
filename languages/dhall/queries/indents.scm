; As `dhall format` leaves them: what is long goes on under where it starts, one level into it or none

; let a
;     : b
;     = c
(let_binding) @align @anchor @indent.always

(let_binding) @indent.always

((let_binding
  (assign_operator) @anchor
  .
  [
    (block_comment)
    (line_comment)
  ]*
  .
  (_) @indent.always)
  (#not-same-line? @anchor @indent.always))

; { a =
;     b
((record_literal_entry
  (assign_operator) @_sign
  .
  [
    (block_comment)
    (line_comment)
  ]*
  .
  (_) @_value) @align @anchor @indent.always
  (#not-same-line? @_sign @_value))

((record_type_entry
  (type_operator) @_sign
  .
  [
    (block_comment)
    (line_comment)
  ]*
  .
  (_) @_value) @align @anchor @indent.always
  (#not-same-line? @_sign @_value))

; What has operators starts one level further in, for its signs
((let_binding
  (assign_operator) @anchor
  .
  [
    (block_comment)
    (line_comment)
  ]*
  .
  (expression
    [
      (and_expression)
      (assert_expression)
      (combine_expression)
      (combine_types_expression)
      (equal_expression)
      (equivalence_expression)
      (import_alt_expression)
      (list_append_expression)
      (not_equal_expression)
      (or_expression)
      (plus_expression)
      (prefer_expression)
      (text_append_expression)
      (times_expression)
    ]) @indent.always)
  (#not-same-line? @anchor @indent.always))

((record_literal_entry
  (assign_operator) @anchor
  .
  [
    (block_comment)
    (line_comment)
  ]*
  .
  (expression
    [
      (and_expression)
      (assert_expression)
      (combine_expression)
      (combine_types_expression)
      (equal_expression)
      (equivalence_expression)
      (import_alt_expression)
      (list_append_expression)
      (not_equal_expression)
      (or_expression)
      (plus_expression)
      (prefer_expression)
      (text_append_expression)
      (times_expression)
    ]) @indent.always)
  (#not-same-line? @anchor @indent.always))

; Of a same node the last pattern says, and where its own lines go is after how it goes from the line above
[
  (application_expression)
  (if_then_else_expression)
  (import)
  (lambda_expression)
  (list_literal)
  (record_literal)
  (record_type)
  (union_type)
] @align @anchor @indent.always

(let_expression) @align @anchor

((primitive_expression
  .
  "(") @align @anchor @indent.always)

; λ(a : Type) →
; λ(b : Type) →
;   c
((lambda_expression
  expression: (expression
    (lambda_expression))) @align @anchor)

((forall_expression) @align @anchor)

; The sign of an operator goes two columns before its first operand
([
  (and_expression)
  (combine_expression)
  (combine_types_expression)
  (completion)
  (equal_expression)
  (equivalence_expression)
  (import_alt_expression)
  (list_append_expression)
  (not_equal_expression)
  (or_expression)
  (plus_expression)
  (prefer_expression)
  (text_append_expression)
  (times_expression)
] @align @anchor
  (#offset! @anchor 0 -2 0 -2))

((assert_expression) @align @anchor
  (#offset! @anchor 0 -2 0 -2))

[
  ")"
  ">"
  "]"
  "else"
  "in"
  "then"
  "}"
] @outdent

; Lists and records have their commas under what opens them
[
  (list_literal
    "," @outdent)
  (record_literal
    "," @outdent)
  (record_type
    "," @outdent)
  (union_type
    "|" @outdent)
]

[
  (block_comment)
  (single_quote_literal)
] @opaque

; What is left open
(ERROR
  [
    (arrow_operator)
    (assign_operator)
  ] @indent @extend)

(ERROR
  "let" @anchor
  (assign_operator) @align @indent.always.twice .)

(ERROR
  "let"
  (assign_operator) @indent.always.twice .)

(ERROR
  [
    ","
    "{"
  ] @_before
  .
  (label) @anchor
  .
  [
    (assign_operator)
    (type_operator)
  ] @align @indent.always @extend .)

; let a
;     : b
(ERROR
  "let" @anchor
  .
  (label) @align @indent.always.twice @extend .)

; ∀(a : Type) →
; ∀(b : Type) →
(ERROR
  (forall_operator) @anchor
  .
  "("
  .
  (label)
  .
  (type_operator)
  .
  (expression)
  .
  ")"
  .
  (arrow_operator) @align @extend .)

; = λ(a : Type) →
;   λ(b : Type) →
;     c
((ERROR
  (lambda_operator) @anchor
  .
  "("
  .
  (label)
  .
  (type_operator)
  .
  (expression)
  .
  ")"
  .
  (arrow_operator) @align @extend .)
  (#not-first-on-line? @anchor))

; a
;   b
;   c
((application_expression
  (_) @_last .) @extend
  (#first-on-line? @_last))

; missing
;   sha256:…
((import
  .
  (missing_import) .) @extend)

; List/fold
;   a
((primitive_expression
  (identifier
    (builtin) @_name @anchor)) @align @indent.always @extend
  (#match? @_name "/")
  (#first-on-line? @anchor))
