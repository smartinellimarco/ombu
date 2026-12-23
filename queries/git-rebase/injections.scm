; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((operation
  (command) @_command
  (message) @injection.content)
  (#any-of? @_command "exec" "x")
  (#set! injection.language "bash"))
