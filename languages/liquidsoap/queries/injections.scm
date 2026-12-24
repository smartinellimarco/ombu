; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((regexp) @injection.content
  (#match? @injection.content "/$")
  (#offset! @injection.content 0 2 0 -1)
  (#set! injection.language "regex")
  (#set! injection.include-children))

((regexp) @injection.content
  (#match? @injection.content "/[a-z]$")
  (#offset! @injection.content 0 2 0 -2)
  (#set! injection.language "regex")
  (#set! injection.include-children))
