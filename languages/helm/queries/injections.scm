; inherits: gotmpl
; From Helix (MPL-2.0).

((text) @injection.content
  (#set! injection.combined)
  (#set! injection.language "yaml"))

; What a `define` has is a text of its own
((text) @injection.content
  (#has-ancestor? @injection.content "define_action")
  (#set! injection.combined "define_action")
  (#set! injection.language "yaml"))
