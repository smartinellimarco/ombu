((comment) @injection.content
  (#set! injection.language "comment"))

; `{method} == "GET"` is CEL
((expression) @injection.content
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "cel")
  (#set! injection.include-children))

((directive
  name: (directive_name) @_name
  .
  (raw_string) @injection.content)
  (#eq? @_name "expression")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "cel")
  (#set! injection.include-children))

; The start of a heredoc says what is in it
((heredoc
  (heredoc_start) @injection.language
  (heredoc_body) @injection.content)
  (#offset! @injection.language 0 2 0 0))
