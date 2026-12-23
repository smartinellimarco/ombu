; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

"include" @keyword.control.import

(include) @string.special.path

[
  "%H"
  "%L"
  "%S"
] @variable.builtin

; Keys
(keysym) @constant

((keysym) @constant.builtin
  (#eq? @constant.builtin "Multi_key"))

((keysym) @constant.builtin
  (#match? @constant.builtin "^dead_"))

[
  (modifier)
  "None"
] @keyword.storage.modifier

; What they write
(string) @string

[
  (hex)
  (octal)
] @constant.character.escape

; Signs
[
  "!"
  "~"
] @operator

":" @punctuation.delimiter

[
  "<"
  ">"
] @punctuation.bracket

(escape_sequence) @constant.character.escape
