((comment) @injection.content
  (#set! injection.language "comment"))

([
  (start_block
    (expression_value) @injection.content)
  (start_subblock
    (expression_value) @injection.content)
  (expression
    (marker)
    (expression_value) @injection.content)
]
  (#set! injection.include-unnamed-children)
  (#set! injection.language "elixir"))

((expression
  .
  "{"
  .
  (expression_value) @injection.content) @_expression
  (#not-match? @_expression "^\\{([^\\[({%]*,|\\s*(\\w+|\"[^\"]*\"): )")
  (#set! injection.include-unnamed-children)
  (#set! injection.language "elixir"))

; {"button", "is-active": @active} is what a tuple has, so it is read as one
((expression
  .
  "{"
  .
  (expression_value)) @injection.content
  (#match? @injection.content "^\\{([^\\[({%]*,|\\s*(\\w+|\"[^\"]*\"): )")
  (#set! injection.include-children)
  (#set! injection.language "elixir"))

((tag
  (start_tag
    (tag_name) @_tag)
  (raw_text) @injection.content)
  (#eq? @_tag "script")
  (#set! injection.language "javascript"))

((tag
  (start_tag
    (tag_name) @_tag)
  (raw_text) @injection.content)
  (#eq? @_tag "style")
  (#set! injection.language "css"))

((macro_component
  (start_component
    (component_name) @_name)
  (raw_text) @injection.content)
  (#match? @_name "Markdown$")
  (#set! injection.language "markdown"))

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
