((comment) @injection.content
  (#set! injection.language "comment"))

; `{method} == "GET"` is CEL
((expression) @injection.content
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "cel"))

((directive
  name: (directive_name) @_name
  .
  (raw_string) @injection.content)
  (#eq? @_name "expression")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "cel"))

[
  (environment_variable)
  (placeholder)
] @injection.word

; The start of a heredoc says what is in it
((heredoc
  (heredoc_start) @injection.language
  (heredoc_body) @injection.content)
  (#not-match? @injection.language "^<<(.|HELP)$")
  (#offset! @injection.language 0 2 0 0))
