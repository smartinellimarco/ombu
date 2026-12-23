[
  (arithmetic
    "(")
  (block_statement)
  (calc)
  (call
    "(")
  (condition
    "(")
  (parameter_list)
  (parenthesis)
  (parenthesized_condition)
  (return_statement
    "(")
  (script)
  (string_interpolation)
  (switch_statement)
  (type_list)
] @rainbow.scope

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @rainbow.bracket

(string_interpolation
  [
    "<"
    ">"
  ] @rainbow.bracket)
