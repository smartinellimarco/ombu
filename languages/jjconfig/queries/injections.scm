; inherits: toml
; From Helix (MPL-2.0).

; https://jj-vcs.github.io/jj/latest/config/
((table
  (bare_key) @_table
  (pair
    (_)
    (string) @injection.content))
  (#any-of? @_table "template-aliases" "templates")
  (#not-match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "jjtemplate"))

((table
  (bare_key) @_table
  (pair
    (_)
    (string) @injection.content))
  (#any-of? @_table "template-aliases" "templates")
  (#match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 3 0 -3)
  (#set! injection.language "jjtemplate"))

((table
  (bare_key) @_table
  (pair
    (_)
    (string) @injection.content))
  (#any-of? @_table "revset-aliases" "revsets")
  (#not-match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "jjrevset"))

((table
  (bare_key) @_table
  (pair
    (_)
    (string) @injection.content))
  (#any-of? @_table "revset-aliases" "revsets")
  (#match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 3 0 -3)
  (#set! injection.language "jjrevset"))

; x = ["util", "exec", "--", "bash", "-c", "…"], with the name of what runs it
((table
  (bare_key) @_table
  (pair
    (array
      .
      (string) @_util
      .
      (string) @_exec
      .
      (string) @_end
      .
      (string) @injection.language
      .
      (string) @_flag
      .
      (string) @injection.content)))
  (#eq? @_table "aliases")
  (#match? @_util "^.util.$")
  (#match? @_exec "^.exec.$")
  (#match? @_end "^.--.$")
  (#match? @_flag "^.-e?ce?.$")
  (#not-match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 1 0 -1)
  (#offset! @injection.language 0 1 0 -1))

((table
  (bare_key) @_table
  (pair
    (array
      .
      (string) @_util
      .
      (string) @_exec
      .
      (string) @_end
      .
      (string) @injection.language
      .
      (string) @_flag
      .
      (string) @injection.content)))
  (#eq? @_table "aliases")
  (#match? @_util "^.util.$")
  (#match? @_exec "^.exec.$")
  (#match? @_end "^.--.$")
  (#match? @_flag "^.-e?ce?.$")
  (#match? @injection.content "^(\"\"\"|''')")
  (#offset! @injection.content 0 3 0 -3)
  (#offset! @injection.language 0 1 0 -1))
