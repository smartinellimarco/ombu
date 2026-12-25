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

; `a &&` goes on below, and what an `elif` asks is already in its `if`
((list) @indent
  (#not-has-parent? @indent "elif_clause" "list"))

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

; What is left open
(ERROR
  [
    "case"
    "for"
    "if"
    "select"
    "until"
    "while"
  ] @opener) @indent @extend

(case_item
  !termination) @extend

(ERROR
  [
    "&&"
    "|"
    "||"
  ] @indent @extend)

; A `\` at the end of the text leaves nothing to read after it
([
  (_
    (_) @anchor
    .
    (ERROR) @indent @extend)
  (ERROR
    (_) @anchor
    .
    (ERROR) @indent @extend)
]
  (#match? @extend "^\\s*$"))

; The commands of a case go on until its `;;`
(ERROR
  (case_item) @extend .)

(case_item
  [
    ";&"
    ";;"
    ";;&"
  ]) @extend.prevent-once
