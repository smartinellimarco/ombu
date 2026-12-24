[
  (arguments)
  (index_expression)
  (do_statement)
  (for_statement)
  (if_statement)
  (parameters)
  (procedure)
  (type_definition)
  (while_statement)
] @indent

; The `case` goes under its `select`
(select_statement) @indent

(case_clause) @outdent

; What goes on after a `_`
[
  (assignment)
  (call_statement)
  (declaration)
  (print_statement)
  (procedure_declaration)
] @indent

[
  ")"
  "]"
  (else_clause)
  (elseif_clause)
  (end_clause)
  (loop_clause)
  (next_clause)
  (wend_clause)
] @outdent
