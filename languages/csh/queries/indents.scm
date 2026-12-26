[
  (alias_command)
  (arithmetic_command)
  (assignment)
  (case_item)
  (command)
  (command_substitution)
  (foreach_statement)
  (if_statement)
  (if_command)
  (pipeline)
  (subshell)
  (switch_statement)
  (while_statement)
] @indent

[
  "else"
  "end"
  "endif"
  "endsw"
] @outdent

; What is quoted is as it is
[
  (heredoc_body)
  (help)
  (raw_string)
  (string)
] @opaque

; The lines of a heredoc start at the margin, as the word that ends it
[
  (heredoc_content)
  (heredoc_end)
  (help)
  (label)
] @margin

; What is left open
(ERROR
  [
    "foreach"
    "if"
    "switch"
    "while"
  ] @opener) @indent @extend

(case_item) @extend

; A `\` at the end of the text leaves nothing to read after it
([
  (_
    (_) @anchor
    .
    (ERROR) @indent @extend)
  (ERROR
    (_) @anchor
    .
    (ERROR) @indent @extend) @_open
]
  (#match? @extend "^\\s*$")
  (#not-match? @_open "[(][^)]*$"))

; a | \
;   b
(ERROR
  [
    "&&"
    "|"
    "|&"
    "||"
  ] @indent @extend
  .
  "\n"? .)
