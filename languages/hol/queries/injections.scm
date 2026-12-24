((comment) @injection.content
  (#set! injection.language "comment"))

; `^(f x)` is of the language around
((code) @injection.content
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.include-children)
  (#set! injection.language "sml"))
