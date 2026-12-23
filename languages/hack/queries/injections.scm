; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((prefixed_string
  prefix: (identifier) @_prefix
  (string) @injection.content)
  (#eq? @_prefix "re")
  (#offset! @injection.content 0 2 0 -2)
  (#set! injection.include-children)
  (#set! injection.language "regex"))
