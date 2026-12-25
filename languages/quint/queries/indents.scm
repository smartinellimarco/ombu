[
  (braced_all)
  (braced_and)
  (braced_any)
  (braced_or)
  (match_expr)
  (module_definition)
  (operator_application)
] @indent

(expr
  [
    "("
    "{"
  ]) @indent

; What goes on in the next line
(operator_definition
  "=" @anchor) @indent

(comment) @opaque
