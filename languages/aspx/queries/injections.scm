; inherits: _pages

((scriptlet
  (code) @injection.content)
  (#set! injection.combined)
  (#set! injection.language "c-sharp"))

([
  (element
    (code) @injection.content)
  (output
    [
      "<%#"
      "<%#:"
      "<%:"
      "<%="
    ]
    (code) @injection.content)
]
  (#set! injection.language "c-sharp"))
