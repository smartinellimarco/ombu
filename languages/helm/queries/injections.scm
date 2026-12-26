; inherits: gotmpl
; From Helix (MPL-2.0).

((text) @injection.content
  (#set! injection.combined)
  (#set! injection.language "yaml")
  (#set! injection.written))

; What a `define` has is a text of its own
((text) @injection.content
  (#has-ancestor? @injection.content "define_action")
  (#set! injection.combined "define_action")
  (#set! injection.language "yaml")
  (#set! injection.written))

; `labels: {{- include "a.labels" . | nindent 4 }}` starts with a line break
((_
  [
    "{{"
    "{{-"
  ] @injection.break
  .
  (chained_pipeline
    (function_call
      function: (identifier) @_function)
    .)
  .
  [
    "-}}"
    "}}"
  ] @injection.break)
  (#eq? @_function "nindent"))
