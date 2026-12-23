; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment_content) @injection.content
  (#set! injection.language "comment"))

((rest) @injection.content
  (#match? @injection.content "^\\s*diff")
  (#set! injection.language "diff"))
