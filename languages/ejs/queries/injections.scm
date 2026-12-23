; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((content) @injection.content
  (#set! injection.combined)
  (#set! injection.language "html"))

; What the code opens, more code closes
((directive
  (code) @injection.content)
  (#set! injection.combined)
  (#set! injection.language "javascript"))

((output_directive
  (code) @injection.content)
  (#set! injection.language "javascript"))

((graphql_directive
  (code) @injection.content)
  (#set! injection.language "graphql"))
