; From Helix (MPL-2.0).

([
  (block_comment)
  (line_comment)
] @injection.content
  (#set! injection.language "comment"))

([
  (doc_comment)
  (module_doc_comment)
] @injection.content
  (#offset! @injection.content 0 3 0 -2)
  (#set! injection.language "markdown"))

((block_comment) @injection.content
  (#match? @injection.content "^/-!")
  (#offset! @injection.content 0 3 0 -2)
  (#set! injection.language "markdown"))

(((module_doc_comment) @injection.content)
  (#offset! @injection.content 0 3 0 -2)
  (#set! injection.language "markdown"))
