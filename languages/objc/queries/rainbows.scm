[
  (abstract_array_declarator)
  (abstract_parenthesized_declarator)
  (alignas_qualifier)
  (alignof_expression)
  (argument_list)
  (array_declarator)
  (array_literal)
  (array_type_specifier)
  (atdef_field)
  (atomic_declaration)
  (attribute "(")
  (attribute_declaration)
  (attribute_specifier)
  (availability)
  (availability_attribute_specifier "(")
  (available_expression)
  (cast_expression "(")
  (catch_clause "(")
  (class_implementation "(")
  (class_interface "(")
  (compound_literal_expression)
  (compound_statement)
  (declaration_list)
  (dictionary_literal)
  (encode_expression)
  (enum_specifier)
  (enumerator_list)
  (field_declaration_list)
  (for_statement)
  (generic_arguments)
  (generic_expression)
  (generic_specifier)
  (gnu_asm_expression)
  (gnu_asm_input_operand)
  (gnu_asm_output_operand)
  (initializer_list)
  (instance_variables)
  (macro_type_specifier)
  (message_expression)
  (method_type)
  (ms_asm_block)
  (ms_declspec_modifier)
  (objc_bridge)
  (offsetof_expression)
  (parameter_list)
  (parameterized_arguments)
  (parenthesized_declarator)
  (parenthesized_expression)
  (preproc_defined "(")
  (preproc_params)
  (property_attributes_declaration)
  (protocol_reference_list)
  (selector_expression)
  (sizeof_expression "(")
  (subscript_designator)
  (subscript_expression)
  (subscript_range_designator)
  (synchronized_statement)
  (typeof_specifier)
  (va_arg_expression)
  (version "(")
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
  (argument_list
    [
      "<"
      ">"
    ] @rainbow.bracket)
  (generic_specifier
    [
      "<"
      ">"
    ] @rainbow.bracket)
  (parameterized_arguments
    [
      "<"
      ">"
    ] @rainbow.bracket)
  (protocol_reference_list
    [
      "<"
      ">"
    ] @rainbow.bracket)
]
