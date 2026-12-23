; From nvim-treesitter (Apache-2.0).

[
  (array_expression)
  (block)
  (block_comment)
  (call_expression)
  (closure_expression)
  (const_item)
  (declaration_list)
  (enum_item)
  (extern_crate_declaration)
  (foreign_mod_item)
  (for_expression)
  (function_item)
  (if_expression)
  (impl_item)
  (let_declaration)
  (loop_expression)
  (macro_definition)
  (macro_invocation)
  (match_arm)
  (match_expression)
  (mod_item)
  (static_item)
  (struct_expression)
  (struct_item)
  (trait_item)
  (type_item)
  (union_item)
  (while_expression)
] @fold

[
  (attribute_item)+
  (line_comment)+
  (use_declaration)+
] @fold
