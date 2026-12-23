; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (class_def)
  (collection)
  (function_block)
  (parameter_call_list)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

; The first parenthesis of the arguments of `if (a)` is outside of them
(function_call
  "(") @indent

[
  (block_comment)
  (string)
] @opaque
