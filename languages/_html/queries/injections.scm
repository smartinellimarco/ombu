; A <script> or a <style> with no end yet
((ERROR
  (start_tag
    (tag_name) @_tag) @_start
  .
  (raw_text) @injection.content)
  (#eq? @_tag "script")
  (#not-match? @_start "\\s(lang|type)\\s*=")
  (#set! injection.language "javascript"))

((ERROR
  (start_tag
    (tag_name) @_tag
    (attribute
      (attribute_name) @_name
      (quoted_attribute_value
        (attribute_value) @injection.language)))
  .
  (raw_text) @injection.content)
  (#any-of? @_tag "script" "style")
  (#any-of? @_name "lang" "type"))

((ERROR
  (start_tag
    (attribute
      (attribute_name) @_name
      (quoted_attribute_value
        (attribute_value) @_type)))
  .
  (raw_text) @injection.content)
  (#eq? @_name "type")
  (#any-of? @_type "" "application/ecmascript" "module" "text/babel" "text/ecmascript" "text/jsx")
  (#set! injection.language "javascript"))

((ERROR
  (start_tag
    (attribute
      (attribute_name) @_name
      (quoted_attribute_value
        (attribute_value) @_type)))
  .
  (raw_text) @injection.content)
  (#eq? @_name "type")
  (#match? @_type "^(importmap|speculationrules|.*\\+json)$")
  (#set! injection.language "json"))

((ERROR
  (start_tag
    (tag_name) @_tag) @_start
  .
  (raw_text) @injection.content)
  (#eq? @_tag "style")
  (#not-match? @_start "\\s(lang|type)\\s*=")
  (#set! injection.language "css"))
