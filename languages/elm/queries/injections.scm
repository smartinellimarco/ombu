; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (line_comment)
  (block_comment)
] @injection.content
  (#set! injection.language "comment"))

((block_comment) @injection.content
  (#match? @injection.content "^[{]-[|]")
  (#offset! @injection.content 0 3 0 -2)
  (#set! injection.language "markdown"))

((glsl_content) @injection.content
  (#set! injection.language "glsl"))

; `\"` is a `"` in what is of another language
((string_escape) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((string_escape) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
