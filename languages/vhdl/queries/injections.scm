; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(line_comment
  (comment_content) @injection.content
  (#set! injection.language "comment"))

(block_comment
  (comment_content) @injection.content
  (#set! injection.language "comment"))
