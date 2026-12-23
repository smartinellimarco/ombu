([
  (line_comment)
  (block_comment)
] @injection.content
  (#set! injection.language "comment"))

([
  (behavior
    docstring: (string) @injection.content)
  (constructor
    docstring: (string) @injection.content)
  (entity
    docstring: (string) @injection.content)
  (method
    docstring: (string) @injection.content)
  (source_file
    docstring: (string) @injection.content)
]
  (#offset! @injection.content 0 3 0 -3)
  (#set! injection.language "markdown"))
