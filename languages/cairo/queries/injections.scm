; From Helix (MPL-2.0).

((line_comment) @injection.content
  (#set! injection.language "comment"))

((line_comment) @injection.content
  (#match? @injection.content "^//(!|/([^/]|$))")
  (#offset! @injection.content 0 3 0 0)
  (#set! injection.language "markdown")
  (#set! injection.combined "lines"))

((macro_invocation
  (token_tree) @injection.content)
  (#set! injection.language "cairo")
  (#set! injection.include-children))

((macro_rule
  (token_tree) @injection.content)
  (#set! injection.language "cairo")
  (#set! injection.include-children))
