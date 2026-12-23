; From nvim-treesitter (Apache-2.0).

([
  (comment)
  (documentation_comment)
] @injection.content
  (#set! injection.language "comment"))

((documentation_comment) @injection.content
  (#offset! @injection.content 0 3 0 0)
  (#set! injection.language "markdown")
  (#set! injection.combined "lines"))

((comment) @injection.content
  (#match? @injection.content "^///")
  (#offset! @injection.content 0 3 0 0)
  (#set! injection.language "markdown")
  (#set! injection.combined "lines"))
