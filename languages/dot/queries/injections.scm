; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((html_internal) @injection.content
  (#set! injection.language "html")
  (#set! injection.include-children))
