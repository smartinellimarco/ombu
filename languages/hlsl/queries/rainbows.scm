[
  (abstract_array_declarator)
  (abstract_parenthesized_declarator)
  (alignas_qualifier)
  (alignof_expression)
  (argument_list)
  (array_declarator)
  (attribute_declaration)
  (attribute_specifier)
  (cbuffer_specifier "(")
  (cast_expression)
  (compound_literal_expression "(")
  (compound_requirement)
  (compound_statement)
  (condition_clause)
  (constraint_conjunction "(")
  (constraint_disjunction "(")
  (declaration_list)
  (decltype)
  (delete_expression "[")
  (effect_annotations)
  (enumerator_list)
  (explicit_function_specifier "(")
  (field_declaration_list)
  (fold_expression)
  (for_range_loop)
  (for_statement)
  (generic_expression)
  (gnu_asm_expression)
  (gnu_asm_input_operand)
  (gnu_asm_output_operand)
  (hlsl_attribute)
  (initializer_list)
  (lambda_capture_specifier)
  (ms_declspec_modifier)
  (new_declarator)
  (noexcept "(")
  (offsetof_expression)
  (parameter_list)
  (parenthesized_declarator)
  (parenthesized_expression)
  (pass_list)
  (preproc_defined "(")
  (preproc_params)
  (preproc_rest)
  (raw_string_literal)
  (requirement_seq)
  (requires_clause "(")
  (sizeof_expression "(")
  (static_assert_declaration)
  (structured_binding_declarator)
  (state_list)
  (subscript_argument_list)
  (subscript_designator)
  (subscript_range_designator)
  (template_argument_list)
  (template_parameter_list)
  (throw_specifier)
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
  (effect_annotations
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
