; From Helix (MPL-2.0).

(comment) @comment.line

(section
  (name) @markup.heading)

(assign
  (key) @variable.other.member)

(value) @string

((value) @constant.numeric
  (#match? @constant.numeric "^\\s*-?[0-9]+(\\.[0-9]+)?\\s*$"))

((value) @constant.builtin.boolean
  (#match? @constant.builtin.boolean "^\\s*(true|false|yes|no)\\s*$"))

"=" @operator

[
  "["
  "]"
] @punctuation.bracket
