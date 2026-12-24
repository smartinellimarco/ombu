([
  (code_begin)
  (code_end)
  (text)
] @injection.content
  (#set! injection.language "latex")
  (#set! injection.combined))

; The code of a file is one module
((code) @injection.content
  (#set! injection.language "agda")
  (#set! injection.combined))
