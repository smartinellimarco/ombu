; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (one_line_comment)
  (block_comment)
] @injection.content
  (#set! injection.language "comment"))

((macro_text) @injection.content
  (#set! injection.language "systemverilog"))
