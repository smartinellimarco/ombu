; From nvim-treesitter (Apache-2.0).

([
  (comment_block)
  (comment_line)
] @injection.content
  (#set! injection.language "comment"))

([
  (doc_block)
  (doc_line)
] @injection.content
  (#set! injection.language "doxygen"))

((preproc_code) @injection.content
  (#set! injection.language "enforce"))
