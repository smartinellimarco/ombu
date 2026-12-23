; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (comment)
  (line_continuation_comment)
] @injection.content
  (#set! injection.language "comment"))

((shell_fragment) @injection.content
  (#set! injection.language "bash")
  (#set! injection.include-children))
