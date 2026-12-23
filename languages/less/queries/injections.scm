; From Helix (MPL-2.0).

([
  (comment)
  (js_comment)
] @injection.content
  (#set! injection.language "comment"))

((javascript_value) @injection.content
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "javascript"))
