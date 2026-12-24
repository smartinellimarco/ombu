; inherits: _jinja

((front_matter) @injection.content
  (#not-match? @injection.content "^---(js|json|toml)\\b")
  (#set! injection.language "yaml"))

; ---js
((front_matter) @injection.content
  (#match? @injection.content "^---js\\b")
  (#offset! @injection.content 1 0 0 -3)
  (#set! injection.language "javascript"))
