; inherits: _semicolon
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (asm_sequence)
  (binary_expression)
  (method_call_expression)
  (return_statement)
  (ternary_expression)
] @indent

[
  "}>CONT"
  "}>c"
  "}>s"
] @outdent

(comment) @opaque
