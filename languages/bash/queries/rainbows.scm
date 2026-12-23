; From Helix (MPL-2.0).

[
  (arithmetic_command)
  (arithmetic_expansion)
  (array_entry)
  (c_style_for_statement)
  (process_substitution)
  (regex)
  (function_definition "(")
  (compound_statement)
  (subshell)
  (test_command)
  (subscript)
  (parenthesized_expression)
  (array)
  (expansion)
  (command_substitution "$(")
  (extglob_pattern)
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
