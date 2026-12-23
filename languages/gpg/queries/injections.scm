((comment) @injection.content
  (#set! injection.language "comment"))

((option
  name: (name) @_name
  value: (string) @injection.content)
  (#eq? @_name "photo-viewer")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "bash"))

((option
  name: (name) @_name
  value: [
    (operator)
    (word)
  ]+ @injection.content)
  (#eq? @_name "photo-viewer")
  (#set! injection.language "bash"))
