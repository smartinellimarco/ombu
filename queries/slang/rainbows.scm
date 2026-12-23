[
  (argument_list)
  (cast_expression)
  (compound_statement)
  (condition_clause)
  (declaration_list)
  (enumerator_list)
  (extension_specifier)
  (field_declaration_list)
  (for_range_loop)
  (for_statement)
  (hlsl_attribute)
  (initializer_list)
  (parameter_list)
  (parenthesized_expression)
  (sizeof_expression)
  (subscript_argument_list)
  (template_argument_list)
  (template_parameter_list)
] @rainbow.scope

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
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
