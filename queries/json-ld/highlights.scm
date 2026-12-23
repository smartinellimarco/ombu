; inherits: json
; From Helix (MPL-2.0).

; https://www.w3.org/TR/json-ld/#syntax-tokens-and-keywords
((string
  (string_content) @keyword)
  (#any-of? @keyword "@base"
    "@container" "@context" "@direction" "@graph" "@id" "@import" "@included" "@index" "@json" "@language"
    "@list" "@nest" "@none" "@prefix" "@propagate" "@protected" "@reverse" "@set" "@type" "@value"
    "@version" "@vocab"))

([
  (pair
    value: (string
      (string_content) @string.special.url))
  (array
    (string
      (string_content) @string.special.url))
]
  (#match? @string.special.url "^https?://"))

((pair
  key: (string
    (string_content) @_key)
  value: (string
    (string_content) @constant.builtin))
  (#eq? @_key "@direction")
  (#any-of? @constant.builtin "ltr" "rtl"))
