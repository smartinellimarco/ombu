; inherits: _pages

([
  (ERROR
    "<%" @_before
    .
    (code) @injection.content)
  (scriptlet
    (code) @injection.content)
]
  (#set! injection.combined)
  (#set! injection.language "java"))

([
  (declaration
    (code) @injection.content)
  (ERROR
    "<%=" @_before
    .
    (code) @injection.content)
  (output
    (code) @injection.content)
]
  (#set! injection.language "java"))

((expression) @injection.content
  (#set! injection.language "el"))

(interpolation) @injection.word
