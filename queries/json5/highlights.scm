; From Helix (MPL-2.0).

[
  (true)
  (false)
] @constant.builtin.boolean
(null) @constant.builtin

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^[^xX]*[.eE]"))

(string) @string
(comment) @comment.line

(member
  name: (_) @variable.other.member)

["," ":"] @punctuation.delimiter
[
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
