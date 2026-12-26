; inherits: _html
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((script_element
  (start_tag) @_start
  (raw_text) @injection.content)
  (#not-match? @_start "\\s(lang|type)\\s*=")
  (#set! injection.combined "parent")
  (#set! injection.language "javascript"))

; <script type="text/typescript">, <script lang="ts">
((script_element
  (start_tag
    (attribute
      (attribute_name) @_name
      (quoted_attribute_value
        (attribute_value) @injection.language)))
  (raw_text) @injection.content)
  (#any-of? @_name "lang" "type")
  (#set! injection.combined "parent"))

((script_element
  (start_tag
    (attribute
      (attribute_name) @_name
      (quoted_attribute_value
        (attribute_value) @_type)))
  (raw_text) @injection.content)
  (#eq? @_name "type")
  (#any-of? @_type "" "application/ecmascript" "module" "text/babel" "text/ecmascript" "text/jsx")
  (#set! injection.combined "parent")
  (#set! injection.language "javascript"))

((script_element
  (start_tag
    (attribute
      (attribute_name) @_name
      (quoted_attribute_value
        (attribute_value) @_type)))
  (raw_text) @injection.content)
  (#eq? @_name "type")
  (#match? @_type "^(importmap|speculationrules|.*\\+json)$")
  (#set! injection.combined "parent")
  (#set! injection.language "json"))

((style_element
  (raw_text) @injection.content)
  (#set! injection.combined "parent")
  (#set! injection.language "css"))

((attribute
  (attribute_name) @_name
  [
    (attribute_value) @injection.content
    (quoted_attribute_value
      (attribute_value) @injection.content)
  ])
  (#eq? @_name "style")
  (#set! injection.combined "parent")
  (#set! injection.language "css"))

; The events of a page, and the attributes of htmx, Alpine and Vue
((attribute
  (attribute_name) @_name
  [
    (attribute_value) @injection.content
    (quoted_attribute_value
      (attribute_value) @injection.content)
  ])
  (#match? @_name "^(on[a-z]+|hx-on[:-].+|x-(bind|data|effect|for|html|id|if|init|intersect|model|on|show|text|trap)([.:].*)?|v-(bind|else-if|html|if|model|on|show|text)([.:].*)?)$")
  (#set! injection.combined "parent")
  (#set! injection.language "javascript"))

; The short ones of Vue and Alpine. In a component of Ember, `<Button @text="a b">`, it is what it is given
((_
  (tag_name) @_tag
  (attribute
    (attribute_name) @_name
    [
      (attribute_value) @injection.content
      (quoted_attribute_value
        (attribute_value) @injection.content)
    ]))
  (#match? @_tag "^[a-z][^.:]*$")
  (#match? @_name "^[@:][a-z]")
  (#set! injection.combined "parent")
  (#set! injection.language "javascript"))

((attribute
  (attribute_name) @_name
  [
    (attribute_value) @injection.content
    (quoted_attribute_value
      (attribute_value) @injection.content)
  ])
  (#eq? @_name "pattern")
  (#set! injection.combined "parent")
  (#set! injection.language "regex"))

((element
  (start_tag
    (tag_name) @_tag)
  (text) @injection.content)
  (#any-of? @_tag "py-repl" "py-script")
  (#set! injection.language "python"))

; What is put in after the name of a tag is an attribute, and the scanner knows it by its capitals:
; `<div{{ attributes }}>`
((document)
  (#set! injection.word "capital"))

; A block of a template is one more element: what it holds goes one level in
((document)
  (#set! injection.block "element"))
