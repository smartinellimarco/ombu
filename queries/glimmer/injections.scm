; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment_statement) @injection.content
  (#set! injection.language "comment"))

((script_element
  (raw_text) @injection.content)
  (#set! injection.language "javascript"))

((style_element
  (raw_text) @injection.content)
  (#set! injection.language "css"))
