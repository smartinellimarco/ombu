; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((comment) @injection.content
  (#match? @injection.content "^/[*][*][^*/]")
  (#set! injection.language "jsdoc"))

((style_element
  (raw_text) @injection.content)
  (#set! injection.language "css"))

((regex_pattern) @injection.content
  (#set! injection.language "regex"))
