[
  (argument_value "(")
  (arguments)
  (array)
  (arrow_function "(")
  (assignment_statement "(")
  (binary_expression "(")
  (filter_identifier ["(" "["])
  (for_statement "(")
  (from_statement "(")
  (function_identifier ["(" "["])
  (hash)
  (hash_key "(")
  (hash_value "(")
  (if_statement "(")
  (import_statement "(")
  (interpolated_string ["#{" "("])
  (output_directive "(")
  (parameters)
  (tag_statement "(")
  (ternary_expression "(")
  (test_expression "(")
  (unary_expression "(")
  (variable ["(" "["])
] @rainbow.scope

[
  "("
  ")"
  "["
  "]"
] @rainbow.bracket

[
  (hash
    [
      "{"
      "}"
    ] @rainbow.bracket)
  (interpolated_string
    [
      "#{"
      "}"
    ] @rainbow.bracket)
]
