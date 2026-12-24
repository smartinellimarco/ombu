; From Helix (MPL-2.0).

[
  (true)
  (false)
] @constant.builtin.boolean
(null) @constant.builtin

(name) @constant

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^[^xX]*[.eE]"))

(string) @string
(escape_sequence) @constant.character.escape

(pair
  key: (_) @variable.other.member)

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))


["," ":"] @punctuation.delimiter
[
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
