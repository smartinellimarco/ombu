; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

([
  (assignment
    key: "RUN"
    (value
      (content) @injection.content))
  (assignment
    key: "IMPORT"
    (import_type) @_type
    (value
      (content) @injection.content))
  (match
    key: "PROGRAM"
    (value
      (content) @injection.content))
]
  (#not-any-of? @_type "cmdline" "db" "file" "parent")
  (#set! injection.language "bash"))
