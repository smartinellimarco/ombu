; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (comment)
  (multiline_comment)
] @injection.content
  (#set! injection.language "comment"))

((code) @injection.content
  (#offset! @injection.content 0 2 0 -2)
  (#set! injection.language "cpp"))

; What the tests of LLVM run
((comment) @injection.content
  (#match? @injection.content "^// RUN: ")
  (#offset! @injection.content 0 8 0 0)
  (#set! injection.language "bash"))
