((html) @injection.content
  (#set! injection.combined "parent")
  (#set! injection.language "html"))

((markdown) @injection.content
  (#set! injection.combined "parent")
  (#set! injection.language "markdown"))

((rst) @injection.content
  (#set! injection.combined "parent")
  (#set! injection.language "rst"))

; In all of them they read as a word
[
  (anchor)
  (link)
] @injection.word
