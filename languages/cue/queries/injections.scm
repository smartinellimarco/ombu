; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((unary_expression
  operator: [
    "!~"
    "=~"
  ]
  argument: (string) @injection.content)
  (#not-match? @injection.content "^#")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))

((binary_expression
  operator: [
    "!~"
    "=~"
  ]
  right: (string) @injection.content)
  (#not-match? @injection.content "^#")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))

; `\"` is a `"` in what is of another language
((escape_char) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_char) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What is put in reads as a word
(interpolation) @injection.word
