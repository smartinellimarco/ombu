; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (blockComment)
  (lineComment)
] @injection.content
  (#set! injection.language "comment"))

((docCommentLine) @injection.content
  (#offset! @injection.content 0 3 0 0)
  (#set! injection.language "markdown")
  (#set! injection.combined "lines"))

((unqualifiedAccessExpr
  (identifier) @_function
  (argumentList
    (slStringLiteralExpr
      (slStringLiteralPart) @injection.content)))
  (#eq? @_function "Regex")
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

; `\"` is a `"` in what is of another language
((escapeSequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escapeSequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
