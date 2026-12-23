[
  (abstract_array_declarator)
  (abstract_parenthesized_declarator)
  (alignas_qualifier)
  (alignof_expression)
  (argument_list)
  (array_declarator)
  (attribute_declaration)
  (attribute_specifier)
  (cast_expression)
  (compound_literal_expression)
  (compound_statement)
  (declaration_list)
  (delete_expression "[")
  (enumerator_list)
  (field_declaration_list)
  (for_statement)
  (foreach_instance_statement)
  (foreach_statement)
  (generic_expression)
  (gnu_asm_expression)
  (gnu_asm_input_operand)
  (gnu_asm_output_operand)
  (initializer_list)
  (launch_expression "[")
  (macro_type_specifier)
  (ms_declspec_modifier)
  (new_declarator)
  (offsetof_expression)
  (parameter_list)
  (parenthesized_declarator)
  (parenthesized_expression)
  (preproc_defined "(")
  (preproc_params)
  (short_vector)
  (sizeof_expression "(")
  (soa_qualifier)
  (subscript_designator)
  (subscript_expression)
  (subscript_range_designator)
  (template_argument_list)
  (template_parameter_list)
] @rainbow.scope

[
  "("
  ")"
  "["
  "[["
  "]"
  "]]"
  "{"
  "}"
] @rainbow.bracket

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
