; From nvim-treesitter (Apache-2.0).

[
  (argument_list)
  (dictionary)
  (dictionary_comprehension)
  (elif_clause)
  (else_clause)
  (except_clause)
  (finally_clause)
  (for_statement)
  (python_function_definition)
  (generator_expression)
  (if_statement)
  (list)
  (list_comprehension)
  (parameters)
  (parenthesized_expression)
  (set)
  (set_comprehension)
  (python_string)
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

[
  (anonymous_python_function)
  (function_definition)
  (string)
] @fold
