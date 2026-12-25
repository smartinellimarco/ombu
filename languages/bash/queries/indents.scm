; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (arithmetic_command)
  (array)
  (c_style_for_statement)
  (command)
  (command_substitution)
  (compound_statement)
  (declaration_command)
  (process_substitution)
  (subshell)
  (if_statement)
  (for_statement)
  (while_statement)
  (case_statement)
  (case_item)
  (pipeline)
  (unset_command)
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

; `a &&` goes on below, and what an `elif` asks is already in its `if`. A function defined below a `||` stays where it is
((list
  (_) @_last .) @indent
  (#not-has-parent? @indent "elif_clause" "list")
  (#not-kind-eq? @_last "function_definition"))

; What is quoted is as it is
[
  (ansi_c_string)
  (heredoc_content)
  (raw_string)
  (string)
] @opaque

; The lines of a heredoc start at the margin, as the word that ends it
(heredoc_body
  !indented
  [
    (heredoc_content)
    (heredoc_end)
  ] @margin)

; The ones of a `<<-` are in what opens it
(_
  (_) @anchor
  .
  (heredoc_body
    indented: (heredoc_end) @outdent) @indent)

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
