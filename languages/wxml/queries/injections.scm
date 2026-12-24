((comment) @injection.content
  (#set! injection.language "comment"))

((raw_text) @injection.content
  (#set! injection.language "javascript"))

((expression) @injection.content
  (#has-parent? @injection.content interpolation pair spread)
  (#not-eq? @injection.content "class")
  (#set! injection.include-children)
  (#set! injection.language "javascript"))

((attribute
  (attribute_name) @_name
  (quoted_attribute_value
    (attribute_value) @injection.content))
  (#eq? @_name "style")
  (#set! injection.combined "parent")
  (#set! injection.language "css"))

; What is put in reads as a word
(interpolation) @injection.word
