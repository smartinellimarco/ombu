; From Helix (MPL-2.0).

((html_text) @injection.content
  (#set! injection.combined)
  (#set! injection.include-children)
  (#set! injection.language "html"))

((rust_text) @injection.content
  (#not-has-parent? @injection.content "else_clause" "for_stmt" "if_stmt" "while_stmt")
  (#set! injection.include-children)
  (#set! injection.language "rust"))

; `if a {}` is what there is to read of an `@if a { <b>c</b> }`
((_
  [
    (close_brace)
    (open_brace)
    (rust_text)
  ] @injection.content) @_statement
  (#kind-eq? @_statement "for_stmt" "if_stmt" "while_stmt")
  (#set! injection.combined "parent")
  (#set! injection.include-children)
  (#set! injection.language "rust"))
