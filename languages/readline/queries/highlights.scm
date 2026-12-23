; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

"set" @keyword

"$include" @keyword.control.import

[
  "$else"
  "$endif"
  "$if"
] @keyword.control.conditional

; Settings
[
  (bell_variable)
  (bool_variable)
  (edit_mode_variable)
  (keymap_variable)
  (number_variable)
  (string_variable)
  "mode"
  "term"
  "version"
] @variable.builtin

[
  (bell_value)
  (edit_mode_value)
  (keymap_value)
] @constant.builtin

(bool_value) @constant.builtin.boolean

(number_value) @constant.numeric.integer

(version_number) @constant.numeric.float

[
  (application_name)
  (string_value)
  (term_name)
] @string

(file_path) @string.special.path

; Keys and what they do
[
  (keyseq)
  (macro)
] @string

(symbolic_character_name) @constant.builtin

(key_literal) @constant.character

(escape_sequence) @constant.character.escape

(function_name) @function

; Signs
[
  "!="
  "<"
  "<="
  "="
  "=="
  ">"
  ">="
] @operator

[
  "-"
  ":"
] @punctuation.delimiter
