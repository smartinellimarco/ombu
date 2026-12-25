; From Helix (MPL-2.0).

[
  (preproc_params)
  (preproc_rest)
  (preproc_defined "(")
  (argument_list)
  (attribute_specifier)
  (ms_declspec_modifier)
  (declaration_list)
  (parenthesized_declarator)
  (parenthesized_expression)
  (abstract_parenthesized_declarator)
  (array_declarator)
  (compound_statement)
  (initializer_list)
  (compound_literal_expression)
  (enumerator_list)
  (field_declaration_list)
  (parameter_list)
  (for_statement)
  (macro_type_specifier)
  (subscript_expression)
  (subscript_designator)
  (cast_expression)
  (abstract_array_declarator)
  (alignas_qualifier)
  (alignof_expression)
  (generic_expression)
  (gnu_asm_expression)
  (gnu_asm_input_operand)
  (gnu_asm_output_operand)
  (offsetof_expression)
  (sizeof_expression "(")
  (subscript_range_designator)
] @rainbow.scope

; What a macro stands for can close what another one opened
(translation_unit
  "}") @rainbow.scope

[
  "(" ")"
  "{" "}"
  "[" "]"
] @rainbow.bracket
