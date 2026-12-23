([
  (block_comment)
  (line_comment)
] @injection.content
  (#set! injection.language "comment"))

([
  (code)
  (shebang_attribute)
  (use)
] @injection.content
  (#set! injection.include-unnamed-children)
  (#set! injection.language "rust"))

((regex_content) @injection.content
  (#set! injection.language "regex"))
