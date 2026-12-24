; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((description
  (string_value) @injection.content)
  (#match? @injection.content "^\"\"\"")
  (#offset! @injection.content 0 3 0 -3)
  (#set! injection.language "markdown"))

; What a template puts in on a line of its own is no name here
((source_file)
  (#set! injection.alone "break"))
