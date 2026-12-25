; From Helix (MPL-2.0).

[
  (arguments)
  (array)
  (assign_field)
  (assign_local)
  (assign_receiver_field)
  (block)
  (bounds)
  (cast)
  (class)
  (class_pattern)
  (compound_assign_field)
  (compound_assign_local)
  (compound_assign_receiver_field)
  (define_constant)
  (define_variable)
  (grouped_expression)
  (implement_trait)
  (match)
  (or_pattern)
  (reopen_class)
  (replace_field)
  (replace_local)
  (symbols)
  (trait)
  (tuple)
  (tuple_pattern)
  (type_arguments)
  (type_parameters)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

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
