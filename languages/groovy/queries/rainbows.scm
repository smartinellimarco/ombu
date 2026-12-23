; From Helix (MPL-2.0).

[
  (argument_list "(")
  (closure)
  (for_in_loop)
  (for_parameters)
  (generic_parameters)
  (generics)
  (index)
  (interpolation "{")
  (list)
  (map)
  (parameter_list "(")
  (parenthesized_expression)
  (switch_block)
  (try_statement "(")
] @rainbow.scope

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @rainbow.bracket

(generic_parameters ["<" ">"] @rainbow.bracket)
(generics ["<" ">"] @rainbow.bracket)
