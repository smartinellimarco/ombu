; inherits: html
; :class="…", @html="…" and webc:if="…" have JavaScript in them
((attribute
  (attribute_name) @_name
  (quoted_attribute_value
    (attribute_value) @injection.content))
  (#match? @_name "^(:|@(attributes|html|raw|text)$|webc:(else)?if$)")
  (#set! injection.language "javascript"))
