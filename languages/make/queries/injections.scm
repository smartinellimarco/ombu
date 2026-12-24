; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
 (#set! injection.language "comment"))

([
  (shell_command)
  (shell_text)
] @injection.content
  (#set! injection.language "bash"))

; What is put in reads as a word
[
  (automatic_variable)
  (function_call)
  (shell_function)
  (substitution_reference)
  (variable_reference)
] @injection.word
