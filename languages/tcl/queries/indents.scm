[
  (arguments
    "{" @anchor)
  (array_index)
  (braced_word)
  (braced_word_simple)
  (command)
  (command_substitution)
  (expr)
  (expr_cmd)
  (namespace)
  (regexp)
  (regsub)
  (set)
  (switch
    "{" @anchor)
] @indent

[
  "]"
  "}"
] @outdent

[
  (comment)
  (quoted_word)
] @opaque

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
