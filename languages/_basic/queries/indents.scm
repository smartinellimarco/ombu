[
  (arguments)
  (index_expression)
  (do_statement)
  (for_statement)
  (if_statement)
  (procedure)
  (type_definition)
  (while_statement)
] @indent

; The `case` goes under its `select`
(select_statement) @indent

(case_clause) @outdent

; a = b _
;     + c
((line_continuation) @join
  (#not-has-ancestor? @join "arguments" "parameters" "parenthesized"))

[
  (else_clause)
  (elseif_clause)
  (end_clause)
  (loop_clause)
  (next_clause)
  (wend_clause)
] @outdent
