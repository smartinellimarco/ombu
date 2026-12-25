; inherits: c
; From Helix (MPL-2.0).

[
  (attribute_declaration)
  (compound_requirement)
  (condition_clause)
  (constraint_conjunction "(")
  (constraint_disjunction "(")
  (decltype)
  (delete_expression "[" "]")
  (expansion_statement)
  (explicit_function_specifier "(")
  (fold_expression)
  (for_range_loop)
  (lambda_capture_specifier)
  (new_declarator)
  (new_expression "(")
  (noexcept "(")
  (noexcept_expression "(")
  (raw_string_literal)
  (requirement_seq)
  (requires_clause "(")
  (static_assert_declaration)
  (structured_binding_declarator)
  (subscript_argument_list)
  (template_argument_list)
  (template_declaration "(")
  (template_parameter_list)
  (throw_specifier)
] @rainbow.scope

[
  "[["
  "]]"
] @rainbow.bracket

[
  (template_argument_list
    [
      "<"
      ">"
    ] @rainbow.bracket)
  (template_parameter_list
    [
      "<"
      ">"
    ] @rainbow.bracket)
]
