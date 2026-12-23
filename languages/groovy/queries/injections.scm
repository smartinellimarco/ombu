; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((groovy_doc) @injection.content
  (#set! injection.language "comment")
  (#set! injection.include-children))

((string
  "/"
  (string_content) @injection.content)
  (#set! injection.language "regex"))
