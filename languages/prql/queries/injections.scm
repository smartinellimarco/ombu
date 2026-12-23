; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; s"SELECT …"
((s_string) @injection.content
  (#not-match? @injection.content "^s\"\"\"")
  (#offset! @injection.content 0 2 0 -1)
  (#set! injection.language "sql"))

((s_string) @injection.content
  (#match? @injection.content "^s\"\"\"")
  (#offset! @injection.content 0 4 0 -3)
  (#set! injection.language "sql"))

((from_text
  (keyword_json)
  (literal) @injection.content)
  (#offset! @injection.content 0 3 0 -3)
  (#set! injection.language "json"))
