; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (arguments)
  (array)
  (dictionary)
  (enumerator_list)
  (parameters)
  (parenthesized_expression)
  (subscript_arguments)
  (class_definition)
  (constructor_definition)
  (for_statement)
  (function_definition)
  (get_body)
  (if_statement)
  (lambda)
  (match_statement)
  (pattern_section)
  (set_body)
  (setget)
  (while_statement)
] @indent

[
  (class_definition)
  (constructor_definition)
  (for_statement)
  (function_definition)
  (get_body)
  (if_statement)
  (lambda)
  (match_statement)
  (pattern_section)
  (set_body)
  (setget)
  (while_statement)
] @extend

[
  (break_statement)
  (continue_statement)
  (pass_statement)
  (return_statement)
] @extend.prevent-once

[
  ")"
  "]"
  "}"
  (elif_clause)
  (else_clause)
] @outdent

; What is left open
(ERROR
  [
    "class"
    "elif"
    "else"
    "for"
    "func"
    "if"
    "match"
    "var"
    "while"
  ] @opener) @indent @extend

(string) @opaque
