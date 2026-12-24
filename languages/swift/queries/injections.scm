; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (comment)
  (multiline_comment)
] @injection.content
  (#set! injection.language "comment"))

((comment) @injection.content
  (#match? @injection.content "^///([^/]|$)")
  (#offset! @injection.content 0 3 0 0)
  (#set! injection.language "markdown")
  (#set! injection.combined "lines"))

((regex_literal) @injection.content
  (#not-match? @injection.content "^#")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))

((regex_literal) @injection.content
  (#match? @injection.content "^#/")
  (#offset! @injection.content 0 2 0 -2)
  (#set! injection.language "regex"))

; What is put in reads as a word
(interpolated_expression) @injection.word
