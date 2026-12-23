; inherits: toml
; From Helix (MPL-2.0).

; [tasks]
; simple = "command"
((table
  (bare_key) @_table
  (pair
    (_)
    [
      (string) @injection.content
      (array
        (string) @injection.content)
    ]))
  (#eq? @_table "tasks")
  (#not-match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "bash"))

((table
  (bare_key) @_table
  (pair
    (_)
    [
      (string) @injection.content
      (array
        (string) @injection.content)
    ]))
  (#eq? @_table "tasks")
  (#match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 3 0 -3)
  (#set! injection.language "bash"))

; run = "command", in a table or in one line
((pair
  (bare_key) @_key
  [
    (string) @injection.content
    (array
      (string) @injection.content)
  ])
  (#any-of? @_key "run" "postinstall" "script")
  (#not-match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "bash"))

((pair
  (bare_key) @_key
  [
    (string) @injection.content
    (array
      (string) @injection.content)
  ])
  (#any-of? @_key "run" "postinstall" "script")
  (#match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 3 0 -3)
  (#set! injection.language "bash"))

((pair
  (bare_key) @_key
  [
    (string) @injection.content
    (array
      (string) @injection.content)
  ])
  (#eq? @_key "run_windows")
  (#not-match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "powershell"))

((pair
  (bare_key) @_key
  [
    (string) @injection.content
    (array
      (string) @injection.content)
  ])
  (#eq? @_key "run_windows")
  (#match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 3 0 -3)
  (#set! injection.language "powershell"))
