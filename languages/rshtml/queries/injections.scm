; From Helix (MPL-2.0).

((html_text) @injection.content
  (#set! injection.combined)
  (#set! injection.include-children)
  (#set! injection.language "html"))

((rust_text) @injection.content
  (#not-has-parent? @injection.content "else_clause")
  (#set! injection.include-children)
  (#set! injection.language "rust"))
