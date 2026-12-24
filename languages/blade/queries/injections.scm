; inherits: html
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (parameter)
  (php_only)
] @injection.content
  (#set! injection.include-children)
  (#set! injection.language "php-only"))

; Livewire and Alpine
((attribute
  (attribute_name) @_name
  (quoted_attribute_value
    (attribute_value) @injection.content))
  (#match? @_name "^(on[a-z]+|wire:.+|x-(bind|data|effect|for|html|id|if|init|intersect|model|on|show|text|trap)([.:].*)?|(@|::?)[a-z].*)$")
  (#not-match? @_name "^wire:(dirty|id|key|loading|model|offline|ref|stream|target|transition)")
  (#set! injection.combined "parent")
  (#set! injection.language "javascript"))

; What PHP writes in the code reads as a word
(php_statement) @injection.word

; `@@media` writes `@media`
(escaped_directive) @injection.escape

; <x-alert :message="$message"/>
((start_tag
  (tag_name) @_tag
  (attribute
    (attribute_name) @_name
    (quoted_attribute_value
      (attribute_value) @injection.content)))
  (#match? @_tag "^x-")
  (#match? @_name "^:[a-z]")
  (#set! injection.language "php-only")
  (#set! injection.combined "parent"))

((self_closing_tag
  (tag_name) @_tag
  (attribute
    (attribute_name) @_name
    (quoted_attribute_value
      (attribute_value) @injection.content)))
  (#match? @_tag "^x-")
  (#match? @_name "^:[a-z]")
  (#set! injection.language "php-only")
  (#set! injection.combined "parent"))

; @servers and @task are Envoy's
((envoy
  (text) @injection.content)
  (#set! injection.combined "parent")
  (#set! injection.language "bash"))
