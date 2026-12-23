; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((unary_expression
  operator: [
    "!~"
    "=~"
  ]
  argument: (string) @injection.content)
  (#not-match? @injection.content "^#")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))

((binary_expression
  operator: [
    "!~"
    "=~"
  ]
  right: (string) @injection.content)
  (#not-match? @injection.content "^#")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))
