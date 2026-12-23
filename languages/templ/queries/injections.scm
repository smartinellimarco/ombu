; inherits: go
; From Helix (MPL-2.0).

((element_comment) @injection.content
  (#set! injection.language "comment"))

([
  (script_block_text)
  (script_element_text)
] @injection.content
  (#set! injection.language "javascript"))

((style_element_text) @injection.content
  (#set! injection.language "css"))

((attribute
  name: (attribute_name) @_name
  value: (quoted_attribute_value
    (attribute_value) @injection.content))
  (#eq? @_name "style")
  (#set! injection.language "css"))

((attribute
  name: (attribute_name) @_name
  value: (quoted_attribute_value
    (attribute_value) @injection.content))
  (#match? @_name "^on[a-z]+$")
  (#set! injection.language "javascript"))
