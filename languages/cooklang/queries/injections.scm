; From nvim-treesitter (Apache-2.0).

([
  (block_comment)
  (comment)
] @injection.content
  (#set! injection.language "comment")
  (#set! injection.include-children))

((yaml) @injection.content
  (#set! injection.language "yaml"))
