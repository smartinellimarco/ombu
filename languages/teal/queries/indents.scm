; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (anon_function)
  (arguments)
  (do_statement)
  (enum_declaration)
  (function_statement)
  (generic_for_statement)
  (if_statement)
  (interface_declaration)
  (macroexp_declaration)
  (macroexp_statement)
  (numeric_for_statement)
  (parenthesized_expression)
  (record_declaration)
  (repeat_statement)
  (return_statement)
  (table_constructor)
  (table_type)
  (var_assignment)
  (var_declaration)
  (while_statement)
] @indent

[
  ")"
  "]"
  "else"
  "elseif"
  "end"
  "until"
  "}"
] @outdent

; What is left open
(ERROR
  [
    "do"
    "enum"
    "for"
    "function"
    "if"
    "interface"
    "record"
    "repeat"
    "while"
  ] @opener) @indent @extend

(ERROR
  "=" @indent @extend)

[
  (comment)
  (string)
] @opaque
