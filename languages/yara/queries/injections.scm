; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((regex_string
  (pattern) @injection.content)
  (#set! injection.language "regex")
  (#set! injection.include-children))
