; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (begin_statement)
  (brace_expansion)
  (case_clause)
  (command)
  (command_substitution)
  (for_statement)
  (function_definition)
  (if_statement)
  (switch_statement)
  (while_statement)
] @indent

[
  ")"
  "else"
  "end"
  "}"
] @outdent

[
  (double_quote_string)
  (single_quote_string)
] @opaque

(case_clause) @extend

; What is left open
(ERROR
  [
    "begin"
    "for"
    "function"
    "if"
    "switch"
    "while"
  ] @opener) @indent @extend

; A `\` goes on in the line below
((command
  (escape_sequence) @_cut .) @extend
  (#match? @_cut "^\\\\\r?\n"))
