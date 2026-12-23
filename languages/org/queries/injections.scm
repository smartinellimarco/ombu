; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.include-children)
  (#set! injection.language "comment"))

((block
  name: (_) @_name
  .
  parameter: (_) @injection.language
  contents: (_) @injection.content)
  (#any-of? @_name "EXPORT" "SRC" "export" "src")
  (#set! injection.include-children))

((latex_env) @injection.content
  (#set! injection.include-children)
  (#set! injection.language "latex"))
