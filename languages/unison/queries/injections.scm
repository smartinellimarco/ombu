; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((doc_block) @injection.content
  (#offset! @injection.content 0 2 0 -2)
  (#set! injection.language "markdown"))
