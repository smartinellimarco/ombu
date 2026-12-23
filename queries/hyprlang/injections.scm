; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((exec
  (string) @injection.content)
  (#set! injection.language "bash"))

; bind = SUPER, Q, exec, kitty
((keyword
  (name) @_bind
  (params
    .
    (_)
    .
    (_)
    .
    (_)?
    .
    (string) @_exec
    .
    (string) @injection.content))
  (#match? @_bind "^bind")
  (#match? @_exec "^\\s*exec\\s*$")
  (#set! injection.language "bash"))

((assignment
  (name) @_name
  (string) @injection.content)
  (#any-of? @_name
    "after_sleep_cmd" "before_sleep_cmd" "lock_cmd" "on-resume" "on-timeout" "reload_cmd" "unlock_cmd")
  (#set! injection.language "bash"))
