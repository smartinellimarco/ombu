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
  (parenthesized_expression)

  ; </>
  (type_parameters)
  (type_arguments)
  (bracketed_type)

  ; [/]
  (array_type)
  (slice_type)
  (array_expression)
  (index_expression)
  (slice_pattern)

  ; attributes #[]
  (attribute_item)
  (inner_attribute_item)

  ; macros

  ; closures
  (closure_parameters)
  (asm_block)
  (asm_parameters)
  (storage_content_list)
  (identifier "[")
  (primitive_type "[")
] @rainbow.scope

; attributes like `#[serde(rename_all = "kebab-case")]`
(attribute arguments: (token_tree) @rainbow.scope)

[
  "#"
  "[" "]"
  "(" ")"
  "{" "}"
] @rainbow.bracket

(type_parameters ["<" ">"] @rainbow.bracket)
(bracketed_type ["<" ">"] @rainbow.bracket)
(type_arguments ["<" ">"] @rainbow.bracket)
(closure_parameters "|" @rainbow.bracket)
