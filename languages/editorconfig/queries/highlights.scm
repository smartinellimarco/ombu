; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

(property) @variable.other.member

; Values
(string) @string

((string) @constant.builtin.boolean
  (#match? @constant.builtin.boolean "^(?i)(true|false)$"))

((string) @constant.numeric.integer
  (#match? @constant.numeric.integer "^[0-9]+$"))

((pair
  key: (property) @_key
  value: (string) @constant.builtin)
  (#match? @_key "^(?i)(indent_style|indent_size|tab_width|end_of_line|charset)$")
  (#match? @constant.builtin "^(?i)(tab|space|lf|cr|crlf|latin1|utf-8|utf-8-bom|utf-16be|utf-16le)$"))

; `unset` is for any property, and `off` is what editors read in `max_line_length`.
((string) @constant.builtin
  (#match? @constant.builtin "^(?i)unset$"))

((pair
  key: (property) @_key
  value: (string) @constant.builtin)
  (#match? @_key "^(?i)max_line_length$")
  (#match? @constant.builtin "^(?i)off$"))

; Globs
(header
  (glob) @string.special.path)

(wildcard) @string.regexp

(character) @constant.character

(character_escape) @constant.character.escape

(integer) @constant.numeric.integer

; Signs
[
  "!"
  "-"
  ".."
  "="
] @operator

[
  ","
  "/"
] @punctuation.delimiter

[
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
