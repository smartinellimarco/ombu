((comment) @injection.content
  (#set! injection.language "comment"))

; What a recipe runs
((command) @injection.content
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "bash"))

((regex) @injection.content
  (#set! injection.language "regex"))
