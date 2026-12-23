; From nvim-treesitter (Apache-2.0).

[
  (argument_list)
  (case_clause)
  (class_definition)
  (dictionary)
  (dictionary_comprehension)
  (elif_clause)
  (else_clause)
  (except_clause)
  (finally_clause)
  (for_statement)
  (function_definition)
  (generator_expression)
  (if_statement)
  (list)
  (list_comprehension)
  (match_statement)
  (parameters)
  (parenthesized_expression)
  (set)
  (set_comprehension)
  (string)
  (try_statement)
  (tuple)
  (while_statement)
  (with_statement)
] @fold

[
  (import_statement)
  (import_from_statement)
]+ @fold

(comment)+ @fold
