; inherits: toml
; From Helix (MPL-2.0).

; https://github.com/cross-rs/cross/blob/main/docs/config_file.md
((pair
  (bare_key) @_key
  (array
    (string) @injection.content))
  (#eq? @_key "pre-build")
  (#not-match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "bash"))

((pair
  (bare_key) @_key
  (array
    (string) @injection.content))
  (#eq? @_key "pre-build")
  (#match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 3 0 -3)
  (#set! injection.language "bash"))
