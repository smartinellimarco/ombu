; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (arithmetic_command)
  (array)
  (c_style_for_statement)
  (command_substitution)
  (declaration_command)
  (if_statement)
  (for_statement)
  (while_statement)
  (case_statement)
  (case_item)
  (unset_command)
] @indent

[
  "fi"
  "do"
  "elif"
  "else"
  "then"
  "done"
  "esac"
] @outdent

((command) @indent
  (#not-eq? @indent ""))

; `a &&` goes on below, and what an `elif` asks is already in its `if`. A function defined below a `||` stays where it is
((list
  (_) @_last .) @indent
  (#not-has-parent? @indent "elif_clause" "list")
  (#not-kind-eq? @_last "function_definition"))

((pipeline) @indent
  (#not-has-parent? @indent "list"))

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
  _ @_before
  .
  [
    "&&"
    "|"
    "||"
  ] @indent @extend
  (#not-kind-eq? @_before "list" "pipeline"))

(ERROR
  [
    (list)
    (pipeline)
  ] @anchor
  .
  [
    "&&"
    "|"
    "||"
  ] @indent @extend)

; What it goes on with is under the one above
((ERROR
  [
    "&&"
    "|"
    "||"
  ] @_before
  .
  (_) @anchor
  [
    "&&"
    "|"
    "||"
  ] @align @extend)
  (#first-on-line? @anchor)
  (#same-line? @anchor @align))

[
  (_
    (_) @anchor
    .
    (ERROR
      .
      [
        "&&"
        "|"
        "||"
      ] @indent @extend))
  (ERROR
    (_) @anchor
    .
    (ERROR
      .
      [
        "&&"
        "|"
        "||"
      ] @indent @extend))
]

; A `\` at the end of the text leaves the name of a command by itself. The words of a `for` are in it already
(ERROR
  _ @_before
  .
  (word) @anchor
  .
  (ERROR) @indent @extend
  (#not-kind-eq? @_before "in" "word")
  (#match? @extend "^\\s*$"))

; The commands of a case go on until its `;;`
(ERROR
  (case_item) @extend .)

(ERROR
  [
    "in"
    (case_item)
  ] @_before
  .
  "("?
  .
  (_)
  .
  ("|"
    .
    (_))*
  .
  ")" @indent @extend .)

(case_item
  [
    ";&"
    ";;"
    ";;&"
  ]) @extend.prevent-once
