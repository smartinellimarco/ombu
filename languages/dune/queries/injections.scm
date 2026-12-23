([
  (comment)
  (block_comment)
] @injection.content
  (#set! injection.language "comment"))

((ocaml) @injection.content
  (#set! injection.language "ocaml"))

((list
  .
  (symbol) @_action
  .
  (string
    (string_content) @injection.content))
  (#any-of? @_action "bash" "system")
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))
