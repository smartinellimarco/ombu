; inherits: toml
; From Helix (MPL-2.0).

; https://git-cliff.org/docs/configuration/changelog
((table
  (bare_key) @_table
  (pair
    (bare_key) @_key
    (string) @injection.content))
  (#eq? @_table "changelog")
  (#any-of? @_key "body" "footer" "header")
  (#not-match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "tera"))

((table
  (bare_key) @_table
  (pair
    (bare_key) @_key
    (string) @injection.content))
  (#eq? @_table "changelog")
  (#any-of? @_key "body" "footer" "header")
  (#match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 3 0 -3)
  (#set! injection.language "tera"))

; https://git-cliff.org/docs/configuration/git
((pair
  (bare_key) @_key
  (string) @injection.content)
  (#any-of? @_key "count_tags"
    "custom_major_increment_regex" "custom_minor_increment_regex" "ignore_tags" "message" "pattern"
    "skip_tags" "tag_pattern")
  (#not-match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))

((pair
  (bare_key) @_key
  (string) @injection.content)
  (#any-of? @_key "count_tags"
    "custom_major_increment_regex" "custom_minor_increment_regex" "ignore_tags" "message" "pattern"
    "skip_tags" "tag_pattern")
  (#match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 3 0 -3)
  (#set! injection.language "regex"))

((inline_table
  (pair
    (bare_key) @_key
    (string) @injection.content))
  (#eq? @_key "body")
  (#not-match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))

((inline_table
  (pair
    (bare_key) @_key
    (string) @injection.content))
  (#eq? @_key "body")
  (#match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 3 0 -3)
  (#set! injection.language "regex"))

((pair
  (bare_key) @_key
  (string) @injection.content)
  (#eq? @_key "replace_command")
  (#not-match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "bash"))

((pair
  (bare_key) @_key
  (string) @injection.content)
  (#eq? @_key "replace_command")
  (#match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 3 0 -3)
  (#set! injection.language "bash"))
