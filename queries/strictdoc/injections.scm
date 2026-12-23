; From Helix (MPL-2.0).

; What StrictDoc reads by default. The links and anchors between are its own.
((text_part
  [
    (normal_string) @injection.content
    (_)
  ]+)
  (#set! injection.language "rst"))

((single_line_normal_string) @injection.content
  (#set! injection.language "rst"))
