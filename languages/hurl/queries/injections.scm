; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

(regex
  (regex_content) @injection.content
  (#set! injection.language "regex")
  (#set! injection.include-children))

((multiline_string
  (multiline_string_type) @injection.language
  (multiline_string_content) @injection.content)
  (#not-eq? @injection.language "raw")
  (#set! injection.include-children)
  (#set! injection.combined "parent"))
