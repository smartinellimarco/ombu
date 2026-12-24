; From Helix (MPL-2.0).

([
  (comment)
  (js_comment)
] @injection.content
  (#set! injection.language "comment"))

((javascript_value) @injection.content
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "javascript"))

; What a template puts in on a line of its own is no name here
((stylesheet)
  (#set! injection.alone "break"))
