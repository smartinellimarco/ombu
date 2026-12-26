; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((content) @injection.content
  (#set! injection.combined)
  (#set! injection.language "html")
  (#set! injection.written))

; All the code is one program, and each piece of it a line
([
  (directive
    (code) @injection.content)
  (output_directive
    (code) @injection.content)
]
  (#set! injection.combined)
  (#set! injection.language "javascript"))

(directive
  .
  _ @injection.break)

(output_directive
  .
  _ @injection.break)

((graphql_directive
  (code) @injection.content)
  (#set! injection.language "graphql"))

; What is put in reads as a word: `<a class=<%= x %>>`
(output_directive) @injection.word
