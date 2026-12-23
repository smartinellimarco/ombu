; From nvim-treesitter (Apache-2.0).

([
  (comment)
  (extra_text)
] @injection.content
  (#set! injection.language "comment"))

((python_expression) @injection.content
  (#set! injection.include-children)
  (#set! injection.language "python"))
