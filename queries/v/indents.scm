; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (argument_list)
  (array_creation)
  (block)
  (const_declaration)
  (enum_declaration)
  (interface_declaration)
  (map_init_expression)
  (match_expression)
  (parameter_list)
  (parenthesized_expression)
  (select_expression)
  (selective_import_list)
  (struct_declaration)
  (type_initializer_body)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

[
  (block_comment)
  (interpreted_string_literal)
  (raw_string_literal)
] @opaque

(struct_field_scope) @outdent
