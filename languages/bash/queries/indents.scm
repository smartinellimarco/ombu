; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (arithmetic_command)
  (array)
  (c_style_for_statement)
  (command)
  (command_substitution)
  (compound_statement)
  (function_definition)
  (process_substitution)
  (subshell)
  (if_statement)
  (for_statement)
  (while_statement)
  (case_statement)
  (case_item)
  (pipeline)
] @indent

[
  ")"
  "}"
  "fi"
  "do"
  "elif"
  "else"
  "then"
  "done"
  "esac"
] @outdent

; What is quoted is as it is
[
  (ansi_c_string)
  (heredoc_body)
  (raw_string)
  (string)
] @opaque

; The lines of a heredoc start at the margin, as the word that ends it
[
  (heredoc_content)
  (heredoc_end)
] @margin
