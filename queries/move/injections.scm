([
  (block_comment)
  (line_comment)
] @injection.content
  (#set! injection.language "comment"))

((line_comment) @injection.content
  (#match? @injection.content "^///([^/]|$)")
  (#set! injection.language "markdown"))
