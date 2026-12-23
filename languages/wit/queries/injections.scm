; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (line_comment)
  (block_comment)
] @injection.content
  (#set! injection.language "comment"))

((line_comment
  (doc_comment) @injection.content)
  (#set! injection.language "markdown")
  (#set! injection.combined "lines"))
