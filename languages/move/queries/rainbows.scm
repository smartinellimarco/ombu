[
  (annotate_expression)
  (annotation)
  (annotation_item "(")
  (arg_list)
  (bind_list "(")
  (bind_named_fields)
  (bind_positional_fields)
  (block)
  (cast_expression)
  (condition_properties)
  (enum_variants)
  (expression_list)
  (field_initialize_list)
  (function_parameters)
  (if_expression)
  (index_expression)
  (match_expression)
  (module_body)
  (named_fields)
  (positional_fields)
  (spec_body)
  (tuple_type)
  (unit_expression)
  (use_module_members)
  (vector_literal)
  (while_expression)
  (address_block)
  (for_expression)
  (proof_body)
  (proof_if)
  (quantifier_trigger)
] @rainbow.scope

[
  "#["
  "("
  ")"
  "["
  "]"
  "vector["
  "{"
  "}"
] @rainbow.bracket

[
  (type_arguments
    [
      "<"
      ">"
    ] @rainbow.bracket)
  (type_parameters
    [
      "<"
      ">"
    ] @rainbow.bracket)
]

[
  (type_arguments)
  (type_parameters)
] @rainbow.scope
