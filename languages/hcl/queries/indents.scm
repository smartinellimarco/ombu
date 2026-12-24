; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (block)
  (for_object_expr)
  (for_tuple_expr)
  (function_call)
  (object)
  (tuple)
] @indent

[
  ")"
  (block_end)
  (object_end)
  (tuple_end)
] @outdent

[
  (comment)
  (heredoc_template)
] @opaque

(ERROR
  [
    (object_start)
    (tuple_start)
  ] @opener) @indent @extend
