; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (blockComment)
  (lineComment)
] @injection.content
  (#set! injection.language "comment"))

((docComment) @injection.content
  (#set! injection.language "markdown"))

((unqualifiedAccessExpr
  (identifier) @_function
  (argumentList
    (slStringLiteralExpr
      (slStringLiteralPart) @injection.content)))
  (#eq? @_function "Regex")
  (#set! injection.language "regex"))
