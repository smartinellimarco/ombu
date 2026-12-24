; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; A block that doesn't say its language can say it in its `#!`
((fenced_code_block
  (code_fence_content) @injection.language @injection.content)
  (#match? @injection.language "^#!")
  (#set! injection.include-unnamed-children))

; The code of a `{{#include a.rs}}` of mdBook is elsewhere
((fenced_code_block
  (info_string
    (language) @injection.language)
  (code_fence_content) @injection.content)
  (#not-match? @injection.content "^\\s*\\{\\{#(include|playground|rustdoc_include)\\b")
  (#set! injection.include-unnamed-children))

((html_block) @injection.content
  (#set! injection.language "html")
  (#set! injection.include-unnamed-children)
  (#set! injection.combined))

((minus_metadata) @injection.content
  (#offset! @injection.content 1 0 -1 0)
  (#set! injection.language "yaml"))

((plus_metadata) @injection.content
  (#offset! @injection.content 1 0 -1 0)
  (#set! injection.language "toml"))

([
  (inline)
  (pipe_table_cell)
] @injection.content
  (#set! injection.language "markdown.inline")
  (#set! injection.include-unnamed-children))
