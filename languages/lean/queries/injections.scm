([
  (block_comment)
  (line_comment)
] @injection.content
  (#set! injection.language "comment"))

([
  (doc_comment)
  (module_doc)
] @injection.content
  (#offset! @injection.content 0 3 0 -2)
  (#set! injection.include-children)
  (#set! injection.language "markdown"))
