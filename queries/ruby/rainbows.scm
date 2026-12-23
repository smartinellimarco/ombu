; From Helix (MPL-2.0).

[
  (begin_block)
  (end_block)
  (singleton_method "(")
  (block_parameters)
  (parenthesized_statements)
  (element_reference)
  (argument_list "(" ")")
  (block)
  (destructured_left_assignment)
  (interpolation "#{")
  (string_array)
  (symbol_array)
  (regex)
  (array)
  (hash)
  (method_parameters "(")
  (array_pattern ["(" "["])
  (destructured_parameter)
  (expression_reference_pattern)
  (find_pattern ["(" "["])
  (hash_pattern ["(" "[" "{"])
  (lambda_parameters "(")
  (parenthesized_pattern)
] @rainbow.scope

[
  "#{"
  "{" "}"
  "(" ")"
  "%w(" "%i("
  "[" "]"
] @rainbow.bracket

(block_parameters "|" @rainbow.bracket)
(regex "/" @rainbow.bracket)
