; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (comment)
  (block_comment)
] @injection.content
  (#set! injection.language "comment"))

; fr"..." of doobie, sql"..." and the like
((interpolated_string_expression
  interpolator: (identifier) @_interpolator
  (interpolated_string) @injection.content)
  (#any-of? @_interpolator "fr" "infix" "sql" "sqlu")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "sql"))

((interpolated_string_expression
  interpolator: (identifier) @_interpolator
  (interpolated_string) @injection.content)
  (#any-of? @_interpolator "json" "parser")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "json"))

((field_expression
  value: (string) @injection.content
  field: (identifier) @_r)
  (#eq? @_r "r")
  (#not-match? @injection.content "^\"\"\"")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))

((field_expression
  value: (string) @injection.content
  field: (identifier) @_r)
  (#eq? @_r "r")
  (#match? @injection.content "^\"\"\"")
  (#offset! @injection.content 0 3 0 -3)
  (#set! injection.language "regex"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What is put in reads as a word
(interpolation) @injection.word
