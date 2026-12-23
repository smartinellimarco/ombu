; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment
  content: (_) @injection.content)
  (#set! injection.language "comment"))

((inline_comment
  content: (_) @injection.content)
  (#set! injection.language "comment"))

((math
  content: (_) @injection.content)
  (#set! injection.include-children)
  (#set! injection.language "latex"))

((code_block
  language: (language) @injection.language
  code: (code) @injection.content)
  (#set! injection.include-unnamed-children))

((raw_block
  info: (raw_block_info
    language: (language) @injection.language)
  content: (content) @injection.content)
  (#set! injection.include-unnamed-children))

((raw_inline
  content: (content) @injection.content
  attribute: (raw_inline_attribute
    language: (language) @injection.language))
  (#set! injection.include-unnamed-children))

((frontmatter
  language: (language) @injection.language
  content: (frontmatter_content) @injection.content))

((frontmatter
  .
  (frontmatter_marker)
  .
  content: (frontmatter_content) @injection.content)
  (#set! injection.language "yaml"))
