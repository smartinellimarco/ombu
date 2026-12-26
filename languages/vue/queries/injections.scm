; inherits: _html
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((script_element
  (start_tag) @_start
  (raw_text) @injection.content)
  (#not-match? @_start "\\s(lang|type)\\s*=")
  (#set! injection.language "javascript"))

((style_element
  (start_tag) @_start
  (raw_text) @injection.content)
  (#not-match? @_start "\\s(lang|type)\\s*=")
  (#set! injection.language "css"))

; <script lang="ts">, <style lang="scss">
((script_element
  (start_tag
    (attribute
      (attribute_name) @_name
      (quoted_attribute_value
        (attribute_value) @injection.language)))
  (raw_text) @injection.content)
  (#eq? @_name "lang"))

((style_element
  (start_tag
    (attribute
      (attribute_name) @_name
      (quoted_attribute_value
        (attribute_value) @injection.language)))
  (raw_text) @injection.content)
  (#eq? @_name "lang"))

; The expressions are read as TypeScript, that takes JavaScript too
((interpolation
  (raw_text) @injection.content)
  (#set! injection.language "typescript"))

((directive_attribute
  (quoted_attribute_value
    (attribute_value) @injection.content))
  (#set! injection.language "typescript"))

((attribute
  (attribute_name) @_name
  (quoted_attribute_value
    (attribute_value) @injection.content))
  (#eq? @_name "style")
  (#set! injection.language "css"))

; A block of a template is one more element: what it holds goes one level in
((document)
  (#set! injection.block "element"))
