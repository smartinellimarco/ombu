([
  (block_comment)
  (line_comment)
] @injection.content
  (#set! injection.language "comment"))

((doc_comment) @injection.content
  (#set! injection.language "markdown")
  (#set! injection.combined "lines")
  (#offset! @injection.content 0 3 0 0))
