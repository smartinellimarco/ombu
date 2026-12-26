; inherits: _html
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((expression
  content: (js) @injection.content)
  (#set! injection.language "javascript"))

((expression
  content: (ts) @injection.content)
  (#set! injection.language "typescript"))

((expression_value
  content: (js) @injection.content)
  (#set! injection.language "javascript"))

((expression_value
  content: (ts) @injection.content)
  (#set! injection.language "typescript"))

((pattern
  content: (js) @injection.content)
  (#set! injection.language "javascript"))

((pattern
  content: (ts) @injection.content)
  (#set! injection.language "typescript"))

((shorthand_attribute
  content: (js) @injection.content)
  (#set! injection.language "javascript"))

((shorthand_attribute
  content: (ts) @injection.content)
  (#set! injection.language "typescript"))

((snippet_type_parameters) @injection.content
  (#set! injection.language "typescript"))

((element
  (start_tag
    (tag_name) @_tag) @_start
  (raw_text) @injection.content)
  (#eq? @_tag "script")
  (#not-match? @_start "\\s(lang|type)\\s*=")
  (#set! injection.language "javascript"))

((element
  (start_tag
    (tag_name) @_tag) @_start
  (raw_text) @injection.content)
  (#eq? @_tag "style")
  (#not-match? @_start "\\s(lang|type)\\s*=")
  (#set! injection.language "css"))

; <script lang="ts">, <style lang="scss">
((element
  (start_tag
    (tag_name) @_tag
    (attribute
      (attribute_name) @_name
      (quoted_attribute_value
        (attribute_value) @injection.language)))
  (raw_text) @injection.content)
  (#any-of? @_tag "script" "style")
  (#eq? @_name "lang"))

((attribute
  (attribute_name) @_name
  (quoted_attribute_value
    (attribute_value) @injection.content))
  (#eq? @_name "style")
  (#set! injection.language "css")
  (#set! injection.combined "parent"))

; What is put in reads as a word
(quoted_attribute_value
  (expression) @injection.word)

; A block of a template is one more element: what it holds goes one level in
((document)
  (#set! injection.block "element"))
