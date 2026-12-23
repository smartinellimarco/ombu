; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (arguments)
  (do_statement)
  (field)
  (for_statement)
  (function_declaration)
  (function_definition)
  (if_statement)
  (method_index_expression)
  (parameters)
  (parenthesized_expression)
  (repeat_statement)
  (table_constructor)
  (while_statement)
] @indent

[
  "end"
  "until"
  "else"
  "elseif"
  "}"
  ")"
] @outdent

; A block with no `end` yet.
(ERROR
  [
    "do"
    "else"
    "function"
    "repeat"
    "then"
  ] @indent @extend)

[
  (string)
  (comment)
] @opaque
