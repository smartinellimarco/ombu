; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

([
  (directive
    (expression_value) @injection.content)
  (expression
    (expression_value) @injection.content)
]
  (#set! injection.include-unnamed-children)
  (#set! injection.language "elixir"))

; What the code opens, more code closes
((directive
  [
    (ending_expression_value)
    (expression_value)
    (partial_expression_value)
  ] @injection.content)
  (#match? @injection.content "(\\b(after|catch|do|else|rescue)|->)\\s*$|^\\s*end\\b")
  (#set! injection.combined)
  (#set! injection.include-unnamed-children)
  (#set! injection.language "elixir"))

((tag
  (start_tag
    (tag_name) @_tag)
  (text)+ @injection.content)
  (#eq? @_tag "script")
  (#set! injection.language "javascript"))

((tag
  (start_tag
    (tag_name) @_tag)
  (text)+ @injection.content)
  (#eq? @_tag "style")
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
  (#match? @_name "^(on[a-z]+|x-.+|@.+)$")
  (#set! injection.language "javascript"))
