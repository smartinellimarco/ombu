([
  (block_comment)
  (line_comment)
] @injection.content
  (#set! injection.language "comment"))

((regex_literal) @injection.content
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))
