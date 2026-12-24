; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((caveat_expr) @injection.content
  (#set! injection.language "cel")
  (#set! injection.include-children))
