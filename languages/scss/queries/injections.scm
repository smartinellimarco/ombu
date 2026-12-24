; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (comment)
  (single_line_comment)
] @injection.content
  (#set! injection.language "comment"))

; What a template puts in on a line of its own is no name here
((stylesheet)
  (#set! injection.alone "break"))
