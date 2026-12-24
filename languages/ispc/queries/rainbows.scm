; inherits: c

[
  (delete_expression "[")
  (export_declaration)
  (foreach_instance_statement)
  (foreach_statement)
  (launch_expression "[")
  (new_declarator)
  (short_vector)
  (soa_qualifier)
  (template_argument_list)
  (template_parameter_list)
] @rainbow.scope

[
  (short_vector
    [
      "<"
      ">"
    ] @rainbow.bracket)
  (soa_qualifier
    [
      "<"
      ">"
    ] @rainbow.bracket)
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
