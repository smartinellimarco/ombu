; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((text) @injection.content
  (#set! injection.combined)
  (#set! injection.language "html"))

((directive
  (expression) @injection.content)
  (#set! injection.include-unnamed-children)
  (#set! injection.language "elixir"))

; What the code opens, more code closes
((directive
  [
    (expression)
    (partial_expression)
  ] @injection.content)
  (#match? @injection.content "(\\b(after|catch|do|else|rescue)|->)\\s*$|^\\s*end\\b")
  (#set! injection.combined)
  (#set! injection.include-unnamed-children)
  (#set! injection.language "elixir"))
