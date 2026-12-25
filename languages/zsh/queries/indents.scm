; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (array)
  (command)
  (command_substitution)
  (compound_statement)
  (function_definition)
  (process_substitution)
  (subshell)
  (if_statement)
  (for_statement)
  (foreach_statement)
  (repeat_statement)
  (select_statement)
  (while_statement)
  (case_statement)
  (case_item)
  (pipeline)
] @indent

[
  ")"
  "}"
  "fi"
  "elif"
  "else"
  "done"
  "esac"
  "end"
  "} elif"
  "} else"
] @outdent

[
  (ansi_c_string)
  (heredoc_body)
  (raw_string)
  (string)
] @opaque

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
  ")" @indent @extend)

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
    ";;"
    (case_fallthrough)
    (case_test_next)
  ]) @extend.prevent-once
