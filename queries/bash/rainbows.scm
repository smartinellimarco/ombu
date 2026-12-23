; From Helix (MPL-2.0).

[
  (arithmetic_expansion)
  (c_style_for_statement)
  (process_substitution)
  (function_definition "(")
  (compound_statement)
  (subshell)
  (test_command)
  (subscript)
  (parenthesized_expression)
  (array)
  (expansion)
  (command_substitution "$(")
  (brace_expression)
  (case_item)
] @rainbow.scope

[
  "(" ")"
  "((" "))"
  "${" "$("
  "{" "}"
  "[" "]"
  "[[" "]]"
  "$(("
  "$["
  "<("
  ">("
] @rainbow.bracket
