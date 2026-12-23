[
  (arguments)
  (array)
  (block)
  (case_expression)
  (case_statement)
  (column_definitions)
  (create_routine)
  (declarations)
  (dollar_string)
  (for_statement)
  (group)
  (if_statement)
  (loop_statement)
  (parameters)
  (query)
  (repeat_statement)
  (routine)
  (struct)
  (values_clause)
  (while_statement)
] @fold

((comment) @fold
  (#match? @fold "^/"))

(comment)+ @fold
