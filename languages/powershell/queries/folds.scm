[
  (argument_list)
  (array_expression)
  (class_definition)
  (comment)
  (enum_definition)
  (function_definition)
  (hash_literal)
  (here_string)
  (method_definition)
  (parameters)
  (switch_statement)
  (verbatim_here_string)
] @fold

((block) @fold
  (#not-has-parent? @fold function_definition method_definition))

(comment)+ @fold
