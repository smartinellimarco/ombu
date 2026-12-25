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
  (#set! injection.language "c-sharp"))

([
  (element
    (code) @injection.content)
  (ERROR
    (start_tag) @_before
    .
    (code) @injection.content)
  (ERROR
    "<%=" @_before
    .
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
