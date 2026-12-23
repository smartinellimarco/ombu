; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (dictionaries)
  (foreach_command)
  (if_condition)
  (list)
  (normal_command)
  (ternaryoperator)
] @indent

[
  ")"
  "]"
  "elif"
  "else"
  "endforeach"
  "endif"
  "}"
] @outdent

(expression_statement
  object: (_)) @indent

(string) @opaque
