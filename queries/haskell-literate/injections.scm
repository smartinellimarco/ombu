; From Helix (MPL-2.0).

; The code of a file is one module, and its lines have to keep their line breaks
([
  (latex_code_line)
  (markdown_code_line)
] @injection.content
  (#set! injection.combined)
  (#set! injection.include-children)
  (#set! injection.language "haskell"))

((bird_line) @injection.content
  (#offset! @injection.content 0 1 0 0)
  (#set! injection.combined)
  (#set! injection.include-children)
  (#set! injection.language "haskell"))
