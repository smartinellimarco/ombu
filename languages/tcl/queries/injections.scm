; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

([
  (regexp
    (braced_word_simple) @injection.content)
  (regsub
    "regsub"
    .
    (simple_word)*
    .
    (braced_word_simple) @injection.content)
]
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))
