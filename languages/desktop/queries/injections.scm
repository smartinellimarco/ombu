; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((entry
  key: (identifier) @_key
  value: (string) @injection.content)
  (#eq? @_key "Exec")
  (#set! injection.language "bash"))

; A `;` in the command makes a list of it.
((entry
  key: (identifier) @_key
  value: (list) @injection.content)
  (#eq? @_key "Exec")
  (#set! injection.language "bash")
  (#set! injection.include-children))
