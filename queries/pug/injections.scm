; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((javascript) @injection.content
  (#set! injection.language "javascript"))

; The text of a script and of a style
((tag
  (tag_name) @_name
  (children
    (content) @injection.content))
  (#eq? @_name "script")
  (#set! injection.language "javascript"))

((tag
  (tag_name) @_name
  (children
    (content) @injection.content))
  (#eq? @_name "style")
  (#set! injection.language "css"))

((filter
  (filter_name) @injection.language
  (content) @injection.content)
  (#not-eq? @injection.language "markdown-it"))

((filter
  (filter_name) @_name
  (content) @injection.content)
  (#eq? @_name "markdown-it")
  (#set! injection.language "markdown"))

; The attributes of Vue
((attribute
  (attribute_name) @_name
  (quoted_attribute_value
    (attribute_value) @injection.content))
  (#match? @_name "^([:@]|v-)")
  (#set! injection.language "javascript"))
