; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((cel_expression) @injection.content
  (#set! injection.language "cel"))

; The start of a heredoc says what is in it
(heredoc
  (heredoc_start) @injection.language
  (heredoc_body) @injection.content)
