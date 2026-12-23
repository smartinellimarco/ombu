; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((let
  name: (identifier) @_name
  value: (text) @injection.content)
  (#eq? @_name "command")
  (#set! injection.language "bash")
  (#set! injection.include-children))
