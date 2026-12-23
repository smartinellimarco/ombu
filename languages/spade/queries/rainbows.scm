; From Helix (MPL-2.0).

[
  (argument_list)
  (array_literal)
  (array_pattern)
  (array_type)
  (attribute)
  (attribute_call)
  (block)
  (braced_parameter_list)
  (enum_body)
  (extern_unit_declaration "(")
  (gen_match_block)
  (generic_list)
  (generic_parameters)
  (impl)
  (index)
  (initial)
  (lambda_params)
  (lambda_unit "(")
  (match_block)
  (mod)
  (named_type_unpack)
  (parameter_list)
  (paren_expression)
  (pipeline_instance)
  (reg_statement)
  (reset)
  (stage_reference)
  (trait)
  (trait_expr "(")
  (tuple_literal)
  (tuple_pattern)
  (tuple_type)
  (turbofish "::<")
  (type "{")
  (unit_declaration "(")
  (unit_definition "(")
  (use_subtree)
  (visibility "(")
] @rainbow.scope

[
  "$("
  "("
  ")"
  "::<"
  "["
  "]"
  "{"
  "}"
] @rainbow.bracket

(generic_list ["<" ">"] @rainbow.bracket)
(generic_parameters ["<" ">"] @rainbow.bracket)
(turbofish ">" @rainbow.bracket)
