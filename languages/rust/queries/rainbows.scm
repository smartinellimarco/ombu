; From Helix (MPL-2.0).

[
  ; {/}
  (declaration_list)
  (field_declaration_list)
  (field_initializer_list)
  (enum_variant_list)
  (block)
  (match_block)
  (use_list)
  (struct_pattern)

  ; (/)
  (ordered_field_declaration_list)
  (arguments)
  (parameters)
  (tuple_type)
  (tuple_expression)
  (tuple_pattern)
  (tuple_struct_pattern)
  (unit_type)
  (unit_expression)
  (visibility_modifier "(")
  (impl_restriction)
  (metavariable "${")
  (modified_bound "[")
  (parenthesized_expression)
  (token_repetition_pattern)

  ; </>
  (type_parameters)
  (type_arguments)
  (bracketed_type)
  (for_lifetimes)

  ; [/]
  (array_type)
  (array_expression)
  (index_expression)
  (slice_pattern)

  ; attributes #[]
  (attribute_item)
  (inner_attribute_item)

  ; macros
  (token_tree)
  (token_tree_pattern)
  (macro_definition)

  ; closures
  (closure_parameters)
  (token_repetition)
  (use_bounds)
] @rainbow.scope

[
  "#"
  "[" "]"
  "(" ")"
  "{" "}" "${"
] @rainbow.bracket

(type_parameters ["<" ">"] @rainbow.bracket)
(bracketed_type ["<" ">"] @rainbow.bracket)
(for_lifetimes ["<" ">"] @rainbow.bracket)
(use_bounds ["<" ">"] @rainbow.bracket)
(type_arguments ["<" ">"] @rainbow.bracket)
(closure_parameters "|" @rainbow.bracket)
