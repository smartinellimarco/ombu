[
  (braced_all)
  (braced_and)
  (braced_any)
  (braced_or)
  (list_literal)
  (match_expr)
  (module_definition)
  (operator_application)
  (record_literal)
  (record_type)
  (tuple_literal)
  (typed_argument_list)
] @indent

(expr
  [
    "("
    "{"
  ]) @indent

; What goes on in the next line
(operator_definition
  "=" @anchor) @indent

[
  ")"
  "]"
  "}"
] @outdent

(comment) @opaque
