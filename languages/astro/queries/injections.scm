; inherits: html
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((frontmatter
  (frontmatter_js_block) @injection.content)
  (#set! injection.language "typescript"))

([
  (attribute_interpolation
    (attribute_js_expr) @injection.content)
  (ERROR
    (attribute_js_expr) @injection.content)
] @_whole
  (#not-has-ancestor? @_whole "html_interpolation")
  (#set! injection.language "tsx"))

; {list.map((i) => <li>{i}</li>)} is one expression, tags and all
((html_interpolation
  (_)+ @injection.content) @_whole
  (#not-has-ancestor? @_whole "html_interpolation")
  (#set! injection.include-children)
  (#set! injection.language "tsx"))
