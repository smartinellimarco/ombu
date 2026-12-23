; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(name) @variable

[
  (wrapFace
    (name) @variable.parameter)
  (wrapFace2
    (name) @variable.parameter)
]

; Runes, and what ends them
(rune) @keyword

((rune) @keyword.control.conditional
  (#any-of? @keyword.control.conditional "?" "?:" "?-" "?+" "?." "?^" "?@" "?~" "?&" "?|" "?=" "?!" "?>" "?<"))

((rune) @keyword.control.repeat
  (#any-of? @keyword.control.repeat "|-" "|^"))

((rune) @keyword.control.import
  (#any-of? @keyword.control.import "/-" "/+" "/=" "/%" "/~" "/*" "/?"))

((rune) @keyword.function
  (#any-of? @keyword.function "|=" "|." "|*" "|~" "|_" "|:" "|$" "++" "+$" "+*"))

((rune) @keyword.storage.type
  (#any-of? @keyword.storage.type "=/" "=+" "=-" "=;" "=*" "=|" "=." "=:" "=^" "=<" "=>"))

[
  (coreTerminator)
  (seriesTerminator)
] @keyword

; What the arms of a core are called
[
  (luslusTall
    (rune)
    .
    (Gap)
    .
    (name) @function)
  (lusbucTall
    (rune)
    .
    (Gap)
    .
    (name) @type)
]

[
  (fashepTall
    (name) @namespace)
  (faslusTall
    (name) @namespace)
]

(gateCall
  .
  (name) @function)

; Literals
[
  (aura)
  (mold)
] @type.builtin

[
  (string)
  (tapeOrCord)
] @string

(knot) @string.special

(number) @constant.numeric.integer

(boolean) @constant.builtin.boolean

[
  (bitcoinAddress)
  (date)
  (ipAddress)
] @constant.numeric

(term) @string.special.symbol

(term
  (name) @string.special.symbol)

(path) @string.special.path

[
  (fullContext)
  (lark)
  (specialIndex)
] @variable.builtin

; Signs
[
  "!"
  "&"
  "*"
  "+"
  "-"
  "/"
  "="
  ">"
  ">>"
  ">>>"
  "?"
  "^"
  "_"
  "`"
  "|"
  "~"
] @operator

[
  ","
  "."
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(interpolation
  [
    "{"
    "}"
  ] @punctuation.special)

(lineComment) @comment.line
