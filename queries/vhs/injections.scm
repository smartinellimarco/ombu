((comment) @injection.content
  (#set! injection.language "comment"))

((type
  (string) @injection.content)
  (#offset! @injection.content 0 1 0 -1)
  (#match? @injection.content "^['`\"]")
  (#set! injection.language "bash"))

((json) @injection.content
  (#set! injection.language "json"))

((regex) @injection.content
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))
