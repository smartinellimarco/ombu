; From Helix (MPL-2.0).

[
  (anonymous_python_function)
  (function_definition)
  (type_parameter)
  (future_import_statement "(")
  (import_from_statement "(")
  (with_clause "(")
  (parameters)
  (parenthesized_list_splat)
  (argument_list)
  (tuple_pattern)
  (variable_expansion)
  (variable_flag)
  (list_pattern)
  (subscript)
  (list)
  (set)
  (tuple)
  (dictionary)
  (dictionary_comprehension)
  (set_comprehension)
  (list_comprehension)
  (generator_expression)
  (parenthesized_expression)
  (inline_python)
  (interpolation)
  (format_expression)
] @rainbow.scope

[
  "${" "${@"
  "(" ")"
  "{" "}"
  "[" "]"
] @rainbow.bracket

; (string ["{{" "}}"] @rainbow.bracket) @rainbow.scope
