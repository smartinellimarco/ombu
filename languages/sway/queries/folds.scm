; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (array_expression)
  (block)
  (block_comment)
  (call_expression)
  (closure_expression)
  (const_item)
  (declaration_list)
  (enum_item)
  (for_expression)
  (function_item)
  (if_expression)
  (impl_item)
  (let_declaration)
  (match_arm)
  (match_expression)
  (mod_item)
  (struct_expression)
  (struct_item)
  (trait_item)
  (type_item)
  (while_expression)
  (asm_block)
  (asm_parameters)
  (storage_content_list)
] @fold

[
  (attribute_item)+
  (line_comment)+
  (use_declaration)+
] @fold
