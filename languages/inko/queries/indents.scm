; From Helix (MPL-2.0).

[
  (array)
  (assign_field)
  (assign_local)
  (assign_receiver_field)
  (bounds)
  (cast)
  (class)
  (compound_assign_field)
  (compound_assign_local)
  (compound_assign_receiver_field)
  (define_constant)
  (define_variable)
  (implement_trait)
  (match)
  (or_pattern)
  (reopen_class)
  (replace_field)
  (replace_local)
  (trait)
] @indent

(string) @opaque

((binary) @indent
  (#not-has-ancestor? @indent "grouped_expression"))

; a
;   .b
;   .c(d)
((call) @indent
  (#breaks-in? @indent))

; What goes below the arrow of a case
((case
  "->" @_arrow
  body: (_) @_body) @indent
  (#not-same-line? @_arrow @_body))

; if a
;     || b {
(ERROR
  [
    "if"
    "match"
    "while"
  ] @opener
  .
  (_) @_condition
  .
  "{" @closer)
