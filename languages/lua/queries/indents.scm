; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (arguments)
  (do_statement)
  (field)
  (for_statement)
  (function_declaration)
  (function_definition)
  (if_statement)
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

; a
;   :b()
;   :c()
([
  (bracket_index_expression)
  (dot_index_expression)
  (function_call)
  (method_index_expression)
] @indent
  (#breaks-in? @indent "dot_index_expression" "method_index_expression"))

; What is left open
(ERROR
  [
    "do"
    "for"
    "function"
    "if"
    "repeat"
    "while"
  ] @opener) @indent @extend

(ERROR
  "=" @indent @extend)

[
  (string)
  (comment)
] @opaque
