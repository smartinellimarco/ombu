; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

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
  (arguments)
  (parameters)
  (tuple_type)
  (tuple_expression)
  (tuple_pattern)
  (unit_type)
  (unit_expression)
  (visibility_modifier "(")
  (parenthesized_expression)

  ; </>
  (type_parameters)
  (type_arguments)

  ; [/]
  (array_type)
  (array_expression)
  (index_expression)
  (slice_pattern)

  ; attributes #[]
  (attribute_item)
  (inner_attribute_item)

  ; macros
  (macro_definition)
  (token_repetition)
  (token_repetition_pattern)
  (token_tree)
  (token_tree_pattern)

  ; closures
  (closure_parameters)
  (constrained_type_parameter "[")
  (tuple_enum_pattern)
] @rainbow.scope

[
  "#"
  "[" "]"
  "(" ")"
  "{" "}"
] @rainbow.bracket

(type_parameters ["<" ">"] @rainbow.bracket)
(type_arguments ["<" ">"] @rainbow.bracket)
(closure_parameters "|" @rainbow.bracket)
