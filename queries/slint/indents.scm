; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (animate_body)
  (anon_struct_block)
  (arguments)
  (block)
  (enum_block)
  (export_statement)
  (global_block)
  (imperative_block)
  (import_statement)
  (interface_block)
  (parens_op)
  (state_definition)
  (states_definition)
  (struct_block)
  (transitions_definition)
  (value_list)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

[
  (block_comment)
  (string_value)
] @opaque

(function_definition
  "(" @anchor) @indent
