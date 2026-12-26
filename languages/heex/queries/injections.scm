; inherits: _html

((comment) @injection.content
  (#set! injection.language "comment"))

; All the code is one program, and each piece of it a line
([
  (directive
    (expression_value) @injection.content)
  (end_block
    (expression_value) @injection.content)
  (start_block
    (expression_value) @injection.content)
  (start_subblock
    (expression_value) @injection.content)
  (expression
    (expression_value) @injection.content)
]
  (#set! injection.combined)
  (#set! injection.include-unnamed-children)
  (#set! injection.language "elixir"))

(_
  [
    "<%"
    "<%/"
    "<%="
    "<%|"
  ] @injection.break)

(expression
  "{" @injection.break)

; A clause has nothing when what follows it is text
((start_subblock
  (expression_value) @_clause
  "%>" @injection.word)
  (#match? @_clause "->\\s*$"))

((script_element
  (start_tag) @_start
  (raw_text) @injection.content)
  (#not-match? @_start "\\s(lang|type)\\s*=")
  (#set! injection.combined "script_element")
  (#set! injection.language "javascript"))

; <script type="text/typescript">, <script lang="ts">
((script_element
  (start_tag
    (attribute
      (attribute_name) @_name
      (quoted_attribute_value
        (attribute_value) @injection.language)))
  (raw_text) @injection.content)
  (#any-of? @_name "lang" "type"))

((script_element
  (start_tag
    (attribute
      (attribute_name) @_name
      (quoted_attribute_value
        (attribute_value) @_type)))
  (raw_text) @injection.content)
  (#eq? @_name "type")
  (#any-of? @_type "" "application/ecmascript" "module" "text/babel" "text/ecmascript" "text/jsx")
  (#set! injection.combined "script_element")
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
  (#set! injection.language "json"))

((style_element
  (raw_text) @injection.content)
  (#set! injection.combined "style_element")
  (#set! injection.language "css"))

((attribute
  (attribute_name) @_name
  (quoted_attribute_value
    (attribute_value) @injection.content))
  (#eq? @_name "style")
  (#set! injection.language "css"))

((attribute
  (attribute_name) @_name
  (quoted_attribute_value
    (attribute_value) @injection.content))
  (#match? @_name "^(on[a-z]+|hx-on[:-].+|x-(bind|data|effect|for|html|id|if|init|intersect|model|on|show|text|trap)([.:].*)?|v-(bind|else-if|html|if|model|on|show|text)([.:].*)?|[@:][a-z].*)$")
  (#set! injection.language "javascript"))

; What is put in reads as a word: `let a = <%= x %>;`
(directive
  "<%=") @injection.word

; A <script> or a <style> with no end yet, alone
((ERROR
  (tag_name) @_tag
  .
  ">"
  .
  (raw_text) @injection.content)
  (#eq? @_tag "script")
  (#set! injection.language "javascript"))

((ERROR
  (tag_name) @_tag
  .
  (attribute
    (attribute_name) @_name
    (quoted_attribute_value
      (attribute_value) @injection.language))
  .
  ">"
  .
  (raw_text) @injection.content)
  (#any-of? @_tag "script" "style")
  (#any-of? @_name "lang" "type"))

((ERROR
  (tag_name) @_tag
  .
  ">"
  .
  (raw_text) @injection.content)
  (#eq? @_tag "style")
  (#set! injection.language "css"))

; A block of a template is one more element: what it holds goes one level in
((fragment)
  (#set! injection.block "element"))
