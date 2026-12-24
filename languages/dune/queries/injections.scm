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

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
