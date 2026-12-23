((comment) @injection.content
  (#set! injection.language "comment"))

((expression) @injection.content
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "sql"))

; Notes are Markdown
((note
  value: (string) @injection.content)
  (#match? @injection.content "^'''")
  (#offset! @injection.content 0 3 0 -3)
  (#set! injection.language "markdown"))
