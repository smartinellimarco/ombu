((comment) @injection.content
  (#set! injection.language "comment"))

; <syntaxhighlight lang="python">
((raw_element
  (start_tag
    name: (tag_name) @_tag
    (attribute
      name: (attribute_name) @_name
      value: [
        (attribute_value) @injection.language
        (quoted_value
          (attribute_text) @injection.language)
      ]))
  (raw_text) @injection.content)
  (#match? @_tag "^(?i:source|syntaxhighlight)$")
  (#match? @_name "^(?i:lang)$"))

((raw_element
  (start_tag
    name: (tag_name) @_tag)
  (raw_text) @injection.content)
  (#match? @_tag "^(?i:ce|chem|math)$")
  (#set! injection.language "latex"))

((raw_element
  (start_tag
    name: (tag_name) @_tag)
  (raw_text) @injection.content)
  (#match? @_tag "^(?i:graph|mapframe|maplink|templatedata)$")
  (#set! injection.language "json"))
